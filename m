Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.161.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796950709;
	b=pDmLNaGqQECTPWQnX6yk2YRelTIVSjuyXGsX/vXcUZhKAAiJ0UxGmSlzr1hU51Pbx2eW
	 1yHdVKTIlpVzGTPN2ylEXds3wgAfDSur0Ju8gXrk3zUCon2/e1yESZieAYXPKTlqj5380
	 DuLztUJryCSa6LHdufAg9l6e6CCTPZuiZL5xsBBiJ8M/Tk1moVCgbtUsEBEf7nJS7R4mO
	 udvvl8rS+LtPu74A4XLwee/VJhEU4JnSRFibI92VUr521S6s69Yqk0gOFt8+lsi5suCB1
	 xtWayMI75Pk8T4ThKwFU3QnWTqahwB7jwHGnAZP7DDOn1hjytUezQueJa3yyQFYb1lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=G1/4m/TsN6mwzWoYWEN1JVSCGS/fAAqAS4c7rcpnBQs=;
	b=ClYWybTC4VES5Q2U8zIe74vQXimscWMToiNlIGAYTnZtcPjqRTJmDXx7o7lmnLl8hzuz
	 xizijUYwlvKOqBQFGcgr9sWdq0kJ5RY5HO5OXG5FtGYX3mHi2BLOhvdaXcPcTChaN3iPg
	 PDUjNdYgso7Yat6Nj0dN9DkqIr6RO8IY8iZsyOV0gsHmCefgBzSHiaPyX3TgOfxHnYixA
	 g3ly913ENQacrV+4ZkfjTNPrPHNg4QUbmiMWPNJ3tV/wL2nwFHoi7vyrjPmOVm9Q47nik
	 W22dO9B0Sc2WtBQecJzJa9CZGXlNacrtpOS4lxI1yXE72+MtZbg6gYWUlQ4QUDxY6lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0U3IO4B;
	arc=fail smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36373606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 00:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36373606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0U3IO4B
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-6d290b10a35so207026eaf.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 16:58:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796950708; cv=none;
        d=google.com; s=arc-20260327;
        b=cSHhkPDbaP/lfWhS9RHNl5NzcO3JAtJLREX/PidMB1gMhMkx7wtflGyfhOLt2cHq1s
         ajjp28QsIN2GlPUBg1urvkq7VqsV/ah+7rfAzZ50rP3dqhUdcOUCW8YzvXW6Dtep6dGe
         8z8bIMgOPG/HSIb0jsg/4sBJ80hayJ8C53+5vUOATgzTaNBxtzkuBJVH1HaN2j/XHGCF
         OhBD5GJ+bOmd6vzKpQCJkYeY29CnIEOnF9A4se8Rb/ueqGDud2IkjUslZmcLtHiqFjD7
         OK4W+fJiTbSiMqI3y07mfZcbP2LHk5awnAMYPXC2wu7rZwbkFaN72caHP+zDZ4tdu+0d
         +4rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=G1/4m/TsN6mwzWoYWEN1JVSCGS/fAAqAS4c7rcpnBQs=;
        fh=0tMhKQf0LFH3r7fxhqExnSwyA0nBEkrMMXnn0wUUuu4=;
        b=lpBK/ef+/uy/m7Z9IgenellG52IJTgdt+rSVjaeZZ6Gg4TU6QMpMhTuMCsYjQ8BAxG
         zeAsUxpeVgibVptMw4IkR2qiWhk0/ui6QLkw86OPyBj3+mlIFhRGo7VaHsQQqWTKJxdO
         dIJT5Wipj1Y/X+DvcAHAjjxAM8yr3UMzeW9zSstpARDnViXleXhjkocZ2drZJBwVlok1
         DhaMNYe/fJUwWf93+g204n11fhAYjPjTmKcQsf0DxJjyoLWl52+AEJtazOrcVgdWqImB
         QCAFgR+sM8p8GN2qm48zeiNn+gmGevo/OOgBkIS73iJGWoSlFM8YkrCPRE4dQ0URRpOM
         fuyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950708; x=1797555508; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1/4m/TsN6mwzWoYWEN1JVSCGS/fAAqAS4c7rcpnBQs=;
        b=E0U3IO4B229r1JDwNwq1SW737v+yrDxWz2D0QwURxUYgsWUlPbuNTr+uutMwF7n3cr
         kBD0bp5ph5FY+Tf5UC9WamhdVO2CG6ROtOjibhhXd42R0gogZH9ajnBOyL4OBrtguwNu
         cfE7ayB9uxIN3SNVM97w2r2mzvyG7wBvT7bwVYNyombDE3uU7d9JBmc25lkOBYB8oFLj
         VaiXjXVHcaqS24u0jPYHL1Prjsk0KxhHHD867C04hJPcYPReEaCJts5g5B/fYOw9VR9h
         URGn4W0BGmOU6dFvgJEV68xZZxzU3JuoYiqHC9hLibF9IQPKpe6888UnjPIv75tVzdf1
         OJsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950708; x=1797555508;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G1/4m/TsN6mwzWoYWEN1JVSCGS/fAAqAS4c7rcpnBQs=;
        b=yAhKvlWYncAbj4dF/IxbUk8mZ0ngBqwZFwhPV1u9t0UVhfkr2Ubf4SDWY8Q8HJFODX
         gQtUXWUMi3i+nN/WsyDUSILMGRPSgQ/uWxXg/SeglZD/Nt/p4sLFdGsKlw3bV+H+t0eZ
         sqnBRUwlJmoytPdHsad5dB4wQNUdlJXF7Qjqbf5ppDv2ueWRUBmwHv7zp3KoZLtA7nkh
         hu8HJHP3E0Vfy3325fK01m6Ca2Qt7GhNVjGSZxscKGcwoXlrKaTUzRzJQfQXbxzJlsTF
         YhFbv9D4xmj2ZBWlKALnRZmLKlDFIfC31HJ1DEEveNTW4oijgmQARMKwQN7l2C4yGYWz
         ovrg==
X-Forwarded-Encrypted: i=1; AL+hErG9cNfXQk4MRrKPNkiE4oZ6FFqhg5c9xH1Y2oZok7CquDqKX7DUt7rZ9R9vu05r6N6wqoBDI+Ilh3wD4ciY@vger.kernel.org
X-Gm-Message-State: APuU4Z9jW8YqdW9924/u14JBQAkUV6cCjjFycShVpG4YqYpzJyLzNT8+
	QJbAH+3stB6vEZ2dqdpE6TTy8RnAv7oSg+yr2jQudZwBtK8hHkh5xJxkCTNQWvHJn5vjuyPn6cn
	VARzrTL3LCzGTusvlOu+R+Y7wWm0CBMA=
X-Gm-Gg: AZFdTZe4yMcj0++xcsdiSlOPU5SzhhJFK2NthOzYE/3rvgla1IVLeRlpsTkGJNGYlzU
	3slgoaqWmb3I2yK2zWowcq0hIukA3Ai+/T7msf5APKWPXiDofeq1/AStB1VA4yFrjcp3DOnz0Y6
	YArNplnwaJ2CfiTWNPJIo8HYVKVOeEQfuDvQJbOjNnYgIF8u9DclrUgfoDC5hwMqSOZb0tyinM2
	xwHOPBl9f/GOADGr7VFR+sMT0c22KH+F49c67AQVv8N8zSj9mCewfQqueuaHvkBDRDhFoYCkMIr
	I8/6p3VE30OJItHrpAAUhQd/rdNuy8PPV9qcld335EeseSWpG+DsNmHT3fIqgIZfkWd7Y6fsSzt
	klA25wk5dqyMcoooeyLoWz5w85hI/ddGXwSoyawzQoQld1O7O/JetUMuvwd1Ff+tFKb/vviU3YM
	R3bJ9QeZjzAhE64Ep0o5hLDUGas16vWvL3DP9iB2uvDMV7sHHLscVOe+1t1MqnKMo7vtY0TQ==
X-Received: by 2002:a05:6820:1c9a:b0:71b:7b70:6716 with SMTP id
 006d021491bc7-71c4cf8779cmr724274eaf.69.1796950708128; Thu, 10 Dec 2026
 16:58:28 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Santiago <farwayer@gmail.com>
Date: Fri, 11 Dec 2026 01:58:17 +0100
X-Gm-Features: Aa3M54oqJvKslW4wGHjo2x37m3MGRy8kNPfFlGKmdbP0LxmymGFT4YBXVH91LU8
Message-ID: <CAGR05a=P0OAJeM6C=eAmZRKyqE0SaaU2rx0JZF_Sz5RzE_RnEQ@mail.gmail.com>
Subject: thermal: qcom-spmi-temp-alarm: trip->priv overwrite keeps cooling
 maps from binding on GEN2 rev 2 and LITE zones
To: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, linux-pm@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Cooling maps on thermal zones of qcom-spmi-temp-alarm GEN2 rev 2 and
LITE peripherals do not bind to cooling devices that register after
the temp alarm probe.

Disclaimer: I am not a kernel developer and the problem was analyzed by
Claude Code, but it does look like this is exactly what happens.

The sequence is:

1. qpnp_tm_probe() calls devm_thermal_of_zone_register().
   thermal_of_populate_trip() sets trip->priv of each trip to the
   trip's device node.

2. While the zone registers, the thermal core tries to bind every
   cooling device registered so far. thermal_of_cm_lookup() matches
   the "trip" phandle of each cooling map against trip->priv:

        if (tr_np != trip->priv)
                continue;

   Cooling devices that already exist bind as expected.

3. qpnp_tm_probe() then calls qpnp_tm_init(). On GEN2 rev 2 and LITE
   peripherals, qpnp_tm_gen2_rev2_configure_trip_temps_cb() and
   qpnp_tm_lite_configure_trip_temps_cb() overwrite trip->priv with
   the stage index:

        trip->priv = THERMAL_INT_TO_TRIP_PRIV(chip->ntrips);

4. When a cooling device registers later, the thermal core runs the
   same lookup on the zone. trip->priv no longer points to the trip
   node, so no cooling map of the zone matches and the device is not
   bound. Nothing is logged.

Whether a cooling map binds thus depends on probe order.

The underlying problem is that trip->priv serves two different purposes
on these zones: thermal_of keeps the trip's device node in it for the
cooling map lookup, and the driver keeps its stage index in it for the
set_trip_temp callbacks.

I hit this on the ASUS Zenbook A16 (UX3607OA, Glymur) with
next-20261209:

1. PMH0104 I_E0 is one of the PMICs that supply the GPU (GX) rail.
   Under sustained GPU load it reaches its first alarm stage, so I
   bound the passive trip of pmh0104-i0-thermal to the GPU in a local
   DT change:

        &pmh0104_i0_thermal {
                trips {
                        pmh0104_i0_passive: trip0 {
                        };
                };

                cooling-maps {
                        map0 {
                                trip = <&pmh0104_i0_passive>;
                                cooling-device = <&gpu 3 3>;
                        };
                };
        };

2. The GPU cooling device registers after the temp alarm probe, so it
   is not bound to pmh0104-i0-thermal: the zone has no cdev entries.

3. Under load the alarm is raised and the GPU frequency does not drop.

4. Reloading the driver (modprobe -r qcom_spmi_temp_alarm; modprobe
   qcom_spmi_temp_alarm) works around it, since the GPU cooling device
   is already registered by then. The zone registers again, the GPU
   cooling device is bound to it (a cdev entry appears in the zone),
   and the GPU frequency drops whenever the alarm is raised.

Thanks,
farwayer
