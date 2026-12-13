# @summary
#   Install ssh server package
#
# @api private
#
class ssh::server::install {
  assert_private()

  if $ssh::server::server_package_name {
    stdlib::ensure_packages ([
        $ssh::server::server_package_name,
      ], {
        'ensure' => $ssh::server::ensure,
    })
  }

  # Only created by the ssh service on some systems, but sshd -t needs it
  if $ssh::server::privsep_dir and $ssh::server::ensure !~ /(absent|purged)/ {
    file { $ssh::server::privsep_dir:
      ensure => directory,
      owner  => 0,
      group  => 0,
      mode   => '0755',
    }

    if $ssh::server::server_package_name {
      Package[$ssh::server::server_package_name] -> File[$ssh::server::privsep_dir]
    }
  }
}
