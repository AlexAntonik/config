let
  alex = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID6f3MkgmZZaFCgeRfPPX8sZZzEswJ3FVvs9l+4+kkB2";

  dell = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIP4ig3EhahqRstrCnCpXht4lB7LRrJvBZ6rHBH/gmTlY";
  swprod = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGfz5/RJvjudWb6h9j8TGhfBFAdNY0KbNkjqnpWmaiX0";

  asusPq = "age1pq1z6ngxrkmec92hwda6awq7ktcpemg3t3qzfcuwnu9yygdtfevrajf5a89fnl7n397y2q7v9cg5p3fchmn2p5d00sp5jvkye46heary6jtr73wscv8cju22zef2svyknhy4g0mzs99z76fm7z884rpfrk8wy8jrjh5gpwv42mf8lcvu4vsrg3v2k90tpjx6z9q9fm62sj9kxdfqfqfxexdned43usemhetsk2dtt49l3qqd6f5wuq5mdt4ygthgrpey6dd79nuknr89vtvszfkchmsfwpxaj2v0wn4ye7t0r44et6jwvq2z6muvg2xptks0er02cplqk3nyd5j7kfvwhu4xpw3n2qjnynct9nskwe4flwcwqgzcnvs4z6leau05a2q5wmuf0z4ft56xp9cxenfklfqe7ymjg46h3kjcskepwc8z2qfmftf3t7ky50h53hld2fmtp7p4vdv4wpkgj4smv3hav4fsvwfe3dek76gy8eyr9qv9e6xnkn6pp7pcxp8tdkvx28ldvky00vzvhcgx5sqy4274ww2ncsessjmnz7vt5ea2vt48pk6taaylmrpg9vhp5v5rddxtn9spsfan4egyzmy5l064jg4wpd7ke5nej43cew9nzlcx3mn52uwz7gv2nfpyudx4t4ms0z6zq0tg96jezjuuxdvea0h8fnujgak8f5hl0xv5cuz8kar8n6m8yqxhfatkkdhqtv4rc4anny483r70gzkfzsxm7r8ndxjn9yly09y0pgchaykra9upr9lj9590y04tj6um05j2xxh05vm3gv9wexkngneyagqgwg30kngsk2wzuztwsr09smj8lmpsxpytw42z8rvzx2sqqrgvu7sgjnpegtuzxn2394gsngk05s35t9avh0ssu0ql8qzkfr58t7qy50nzm4aagr0pvtffdm3erxhg8vsqf30w3cn0qjwcmaxwqk8cayekz9y5hyv6jst9k256dd45e4qz4ft2gt3wfpmdwjh2yuyrzd9ejvclv8wtjr4jnd934p8vwdjhjwa6lq8xdm8wn9xkdrz8g2g4xm0y5etgyfq3ljx7el25j44ze5znwdllcs6hrpjjthxzkcqpxx49pzrddgc353qjcny5r635z3yc56j2m9actwrnctkhukl3ga24jrpzqv8vhuzvvl3sfzl4t2js2n6vswv6xcum45p9vftet8cls889rrd6m2z4merrwlghtgepwq26f4nrucs2cyjcn7jv8frz70aga7xujunsfqu5f90s7q9uu0qpkyf237y68tm5ywd24kc9v4pfvyxy7uja62crj6g5katzk28uasvzd2hmsw5z780pqn9ct9ndstl5gskvnuf5c4pqdc5cyrxlnra8z3r3pe4330l4qgljdxd62wxl0ankthnttp9fqyvaxxqgstnqyfc79fknekgqv9zes8ulmqsr84yf0kce8rtsrsfzq37fwdmuwahshmhsmkzxu44q4n2dj5s5wjy36arw0wqc3ruu7jps9afv0rxgw23vyg8wuaaq8zlmaqd5htgl0hc38jppwx723ujkywt5yr4qhf6j5hhggqdl09040qr39eravk35qcjzqelmdrrwqjlyefxun430aumgtl65ufrwlx0jx5zfvnh2sftdp7nv43kpjrfev9glvlffsgmcrv7sspduxrc3ac4sr544j849nnjuszpswgxvmjpjcxt4gpm54qnfpw79ux0cvwxca6v2jgwgms25svhyypurs2jalrms9raxdc7c7havdsv0gxzfe9p3eyrsggd5nx4z35fyvk2ffxe2h0xqa4f9r8kd8cmm6f2gl59q4e4e983txvuxuppnrf8qulpjhqzmugjkxeellfpggy5zwa9yu7sslkwrj20k2f76f7364edf8xywj2dywr65cquggqk4exh";
in
{
  "asus-sync-cert.pem.age" = {
    publicKeys = [ asusPq ];
    armor = true;
  };
  "asus-sync-key.pem.age" = {
    publicKeys = [ asusPq ];
    armor = true;
  };
  "dell-sync-cert.pem.age" = {
    publicKeys = [ alex dell ];
    armor = true;
  };
  "dell-sync-key.pem.age" = {
    publicKeys = [ alex dell ];
    armor = true;
  };
  "swprod-sync-cert.pem.age" = {
    publicKeys = [ alex swprod ];
    armor = true;
  };
  "swprod-sync-key.pem.age" = {
    publicKeys = [ alex swprod ];
    armor = true;
  };
  "desktop-user-pwd-hash.age" = {
    publicKeys = [ alex ];
    armor = true;
  };
  "server-user-pwd-hash.age" = {
    publicKeys = [ alex dell];
    armor = true;
  };
  "forgejo-runner-dell-token.age" = {
    publicKeys = [ alex dell ];
    armor = true;
  };
  "dell-hermes-env.age" = {
    publicKeys = [ alex dell ];
  };
  "acme-cloudflare-creds.age" = {
    publicKeys = [ alex dell ];
    armor = true;
  };
  "forgejo-admin-password.age" = {
    publicKeys = [ alex dell ];
    armor = true;
  };
  "swprod-user-pwd-hash.age" = {
    publicKeys = [ alex swprod ];
    armor = true;
  };
}