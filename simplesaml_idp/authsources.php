<?php
$config = array(
  // This is a authentication source which handles admin authentication.
      'admin' => array(
          // The default is to use core:AdminPassword, but it can be replaced with
          // any authentication source.
          'core:AdminPassword',
      ),
    'example-userpass' => array(
        'exampleauth:UserPass',
        'lucid:password' => array(
            'uid' => array('student'),
            'nickname' => 'lucid',
            'givenname' => 'Lucid',
            'surname' => 'Programmer',
            'email' => 'lucidprogrammer@hotmail.com',
            'eduPersonAffiliation' => array('member', 'sales'),
        ),

    ),
);
