use strict;
use warnings;
use Module::Build;


my $builder = Module::Build->new(
    dist_abstract      => 'Yote::Locker',
    create_makefile_pl => 'traditional',
    license            => 'perl',
    module_name        => 'Yote::Locker',
    release_status     => 'stable',
    requires => {
        'perl'            => 'v5.16',
    },
    );

$builder->create_build_script();
