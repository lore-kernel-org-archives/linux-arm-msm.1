Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796590777;
	b=P7sID7e/HzQnb+Z95wpWaVdp9ixHmUT5ZCDbyBT2SVMjfoCZ1Xmk6/3CDBOSzIKxfBfD
	 jAFdRQspI5EIH3sE2PYdLOmxb5X1wcQeOWdWkf2X5D+EjEV8JDmJyFpVfI05Fj4r8VlZQ
	 H2lSY6l5R+v4wMPYEPZRHV7nzEpfSO29YUN18YxWr0SA7nYGG6URVsH4pqsm1UhOEioyp
	 P2MZ3vQjE2o1ieuuJIz06ClreA+T9n1FFsYOhCVJVwr5Nco0N02Pzuq0/gTeW377DayTA
	 q/8gn5SdXBOyT8F7LW9fEmT5W6DiT4DeX/7CKjVB7hH4+2SrEBGMtZEFGx7yxcA0rOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=FGp6DM9BRBBGJQWBv/gkIUOCHgF6CDEfAF0pbk5ng4A=;
	b=T1dMwuPkHGbmnJL4yEfTDKkgexdRCm+QVLV4BygSsfvEjGxQsX450Kq01gMqpvopOVa3
	 fp+ckKQ2dCewBQu7WR9lATOkhYF9zh0uEGyeaxWBH/ins11soIvw4aUA4V8Es4PwGKYkD
	 BUl2ARF7KJNj2wn/c8jcqX01Cmy3nBsZuo7BHUys8FmkdPqMkQIZaasxACb/kt0vSr8Dw
	 45PZPX38a6ZAuzwKyFHu6rY1RJQa5d9qvAdlj8+ASzfUXYOuh+S5evS/b9JQYQ40UqIkq
	 d2bXPXC3bxeFIyEjjp1Q1sZhhQRNnqQUT2sGFWmdVzueO+xu2qnGPLwEjiy6iR96EXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hafRUPJf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FE9606A324
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 20:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30FE9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hafRUPJf
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b00dbb47d0so14785001fa.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 12:59:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796590775; cv=none;
        d=google.com; s=arc-20260327;
        b=iMi65J0a6hE1JQvIBjn6vWVZsp5qI0ePFBX9mmeCloUjEu+X+Gxj9JUmD+oQJuiwXS
         bfVEWqB1Us6Lq3bTp0J4WYyJb7UgC+8VlZnO8/TFNcvHPjr9VyYbBUplLooiBpq9jnaC
         O1hCo0a7FF2pwum9eatALxKqfQor3nBH5AjAKVzs/bH7KjUfYJRXCdA5MpgAkrMVo6Xr
         OEvgrWNYo1+N4cBecjbCfy+bzEiFl4aqpWx8rY6WJ0qWeJM3HYZm2TI3vg/CB/K9IG6v
         K9dH832MIvbzNQf5nBDDarkMa2Iej+9i6o7S2wfOb2AeAl7pjwFWjQyt0i5YvU/g/zTA
         D7cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=FGp6DM9BRBBGJQWBv/gkIUOCHgF6CDEfAF0pbk5ng4A=;
        fh=PLkPdNKhr8/wiDz0VpKYJ3SbAQjK6AnC0zrlHrKkPOY=;
        b=JYuuq5C1faTcTeyL7dSIcHFHFc8xm6I0Yqna4gM3MQfFAIVh1tDzgnN80T0h789IST
         iGva3TRAPeaZxmekJUrPp5gtkVdhhdlC/pvN3QKYbIBy6dZxPaELA8OyOYxIWDYp+Keh
         18WQYF5hpVlHi9aQHlgM7jNTlvvIc57LkD++dMDot9PR4sMXzL0wSE4Bn5Uo99S8I2PI
         pix1TLI4qQ3/dTEZt4SRgMPxLQ9YzQQBSbe1i/bJsufwhPCBo+GiY7hA+c3gnJ8viipm
         5SLTIxMQByz+pcvdeplvMAx3JGVXwJo3f4m/x7iKsdWKC23I+8BdBsyOOGOUqFWUb2iV
         W1ww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590775; x=1797195575; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FGp6DM9BRBBGJQWBv/gkIUOCHgF6CDEfAF0pbk5ng4A=;
        b=hafRUPJfQHsPBCHKaBCQTbF7rs0QPZ66+LiJArt5soVB+qjneI4kGI/+0/zZ1bEaR9
         ghC+EvOQuJG4JyoeTTbkqmdyRsFkWAaZlj9kJvJLeqyw32fIZpdqKI4EcDg4kYyv4oER
         /jGegAAvENeSaNeXfCThpR1wuKeH/f4Dw9SVTySjkGqJqaUtJOM5Bzn2c8Ss5atSYI7p
         wtUAx3C/sOsX7rCzYM86eUsocWiRzjiIE2S31tyCuO0tNwatj1faQ5ZUKlJ+ViF6skbm
         tu0zjuTUkyfYOmySzN6idkAtErm+wLNLeWZlWwm7xYfXESgSOh8mNUmmZSo8uKGg8T4c
         2aCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590775; x=1797195575;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FGp6DM9BRBBGJQWBv/gkIUOCHgF6CDEfAF0pbk5ng4A=;
        b=mjDAGMZVpMil9T4CBxZe74ZBWdPUS3cWdtD0uNfTQN5sgcJZtSyjj+DL2aA7pLNF3l
         ZrGap2eEkltKf/dNAcHAUu6U0rOKDI27EWK5hxDQEKSGh/Xd47tPOHQVJ+cqupDKapui
         7C6O0LHdUqObujGdlaFKqW+wkyG5PbdheNGKmUNQ1IvBUP6cd8Wr2IHu49boi4xV6MHQ
         L8wt8yWgpw4VNOSWHJYT5YVBuD6VUVEXAtXL+xBQLMCey7WC2FewOd1nj2k8BUPTrHDA
         vzIMa48lV/e7SQYHl9Viki9A4xuGDryD+eK6WMPbB8PorAvK+WuOffvkby7G4IKR1ROV
         5lzQ==
X-Forwarded-Encrypted: i=1; AL+hErHBTaIBLYkCJbKcMTz6gb1M1YgfM8D1vPyu9MJ6pgYl4/NVf6bVM4djErKTMwBWaU3emIRBiWKlJBmDoqa0@vger.kernel.org
X-Gm-Message-State: AB4q+uE5XNIVtroyeHxUnjv2088ComEGNv8bVlQD829mFvnq9uPIYG9T
	lNY5m93ACzMGKF0mKUr9WhSqlZqC0O15s/MHSGZcpZWeQEl/etbjgL29092PY9HFXGsNxne3ahb
	XrF/XJU4ovmVKXxWZ6pXQkIA0d27OL6I=
X-Gm-Gg: AZFdTZfr/0kh5v6uuf/LzbXaxIXN95H38pVFEjyGdoJCo22Etiya0GjuU6Ccl7HPYar
	tVXzS/+FeL+NOVf5gCbPfyaBKigKQqAkf1F543e9VJprufd2mZ5ySGzBPXGO2TkBW4biAb4r6dp
	1cj0GMeEHzgdzIHSiB2nqzQkrXYYJ4r86SOFdl6nbpsiy38aF6QZBk/YhPixHaNmHWeZDV6ID1J
	3Cwl6Y4ZR6Ku3ZjcxMjALne3mIFBDid5tprte8WIUj0dZyhmntmRPxte4DAqqIONnPFeJyDT3p7
	Teme2MMV+ZWgMSRK8VzPo246M/Py/UiHIcsvnvI5fUuWfGvhs03rm3sIyYyta473mdfChqf9Z1Z
	yYGuMa+8nTMp+kt/ZvawtjlXMonMHjjQsijQbrfA8GgR1C9IxBSdQ0ZPFgVKHn9MIPBfQHBW8d9
	EWSLZn5uF+xIx1bd6gkg==
X-Received: by 2002:a05:651c:41d4:b0:3ab:3b73:4560 with SMTP id
 38308e7fff4ca-3b0043fbb1emr19550141fa.11.1796590775036; Sun, 06 Dec 2026
 12:59:35 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Sun, 6 Dec 2026 21:59:24 +0100
X-Gm-Features: Aa3M54qMxi16QAtO1BAn7tZz_c9Y2TaoMc-GPziMFmGfyB68000NUTUAlbllXyY
Message-ID: <CAPcTEm9F+Cu2SQdpeYxK-_XrUt1G3xSEgeDn3RQT-tk-Bu+dkQ@mail.gmail.com>
Subject: Re: [PATCH 2/5] arm64: dts: qcom: sc8180x: Add Microsoft Surface Pro X
To: val@packett.cool
Cc: jimmie.lin@gmail.com, andersson@kernel.org, konradybcio@kernel.org, 
	abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	luzmaximilian@gmail.com, hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	alexandre.belloni@bootlin.com, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rtc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Val,

This answers your request for hwids from the cellular variants in the
Surface Pro X thread:

https://lore.kernel.org/r/4a7e0f27-60b6-46ec-956b-8897812622a2@packett.cool

That message never reached my inbox, so I can't send this as a threaded
reply, sorry about that.

Here is the cellular SQ2 (carina). fwupd isn't installed on this
machine, so I computed the IDs from the DMI fields with a small script
that reproduces all 15 of Haipeng's GUIDs from his values. The kernel
does not expose bios_release here, so BiosMajorRelease and
BiosMinorRelease are both 0xff, as on Haipeng's unit.

Surface Pro X SQ2 LTE:

BiosVendor: Microsoft Corporation
BiosVersion: 8.256.140
BiosMajorRelease: ff
BiosMinorRelease: ff
Manufacturer: Microsoft Corporation
Family: Surface
ProductName: Surface Pro X
ProductSku: Surface_Pro_X_H_1876
EnclosureKind: 9
BaseboardManufacturer: Microsoft Corporation
BaseboardProduct: Surface Pro X

Hardware IDs, same order and field sets as in Haipeng's list:

HardwareID-0: {b18eebbd-173b-57bb-8cc3-fa35af6c1763}
HardwareID-1: {fb1ca58b-d355-5eec-9fa3-405c884d5f55}
HardwareID-2: {858a14e2-a541-5074-a7ed-c0e3ca250540}
HardwareID-3: {a69f75c4-e2b4-5c7d-88a7-8f710f8deb42}
HardwareID-4: {543c4fc6-a4b0-58fa-a7bc-010641eb42a4}
HardwareID-5: {cc2bc434-a08a-59c0-85ac-2576ed611de6}
HardwareID-6: {4854a9b4-2482-54b7-9888-a9ee49902103}
HardwareID-7: {4ef0b61a-cdaa-5b5e-affa-b513f000a2e9}
HardwareID-8: {b07028e2-19c1-577d-a3c9-2eabef35c2a1}
HardwareID-9: {5d018db8-6de6-55f8-8d8b-4b773caf8450}
HardwareID-10: {db7e6e61-56bf-531d-b594-e4b1660d04aa}
HardwareID-11: {ca2e5189-1d32-509f-88a0-d4ebcc721899}
HardwareID-12: {aca387a9-183e-5da9-8f9d-f460c3f50f54}
HardwareID-13: {f199ec04-d0d9-542b-b035-209532a4d1f6}
HardwareID-14: {cc0aea32-ad2c-5013-8bed-cede6be8c9f4}

As far as I know, 1876 is also the model number of the original SQ1 LTE
(cambria), so the SKU-based IDs may not tell cambria and carina apart.
Output from a cambria unit would show whether only the BiosVersion-based
IDs differ.

A few more data points from this unit. I compared your v1 carina.dtb
(built with the smb2351 labels Haipeng mentioned) against the
devicetree this machine runs every day, which is based on linux-surface.
I have not booted v1 itself, so this is not a Tested-by:

- uart13 (Bluetooth) and uart15 (SAM) need qupv3_id_2 enabled, as
  Haipeng found; their parent is disabled in v1.
- The lid Hall sensor is missing. Here it is TLMM GPIO 121, active low,
  EV_SW/SW_LID, marked as a wakeup source, and it is in daily use.
- The gold cluster's cpufreq LUT on this SQ2 goes up to 3148800 kHz,
  with 3072000 kHz as the step below, which supports Haipeng's
  suggestion to move those two OPPs into the shared dtsi.

I'm happy to boot-test v2 on this carina.

Thanks,
Robert
