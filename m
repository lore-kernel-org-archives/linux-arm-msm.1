Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295076;
	b=hsp0aLY7KSuiVtkKrGuMlM9zbLlXgywh+glAex+/YIz27ZXzErNY9eowj0f6bkoHSTl0
	 BwqTHpoI2Wi3MPHESUWmkpxnvYUW+F35Z43WghpVLxR7AKNshF3HW5n4Onrp1+wwJ0BVE
	 fJsXmLZAHbHWIAdXiKstvj/1qZXVcAPBfhZ1yuwhmsy1r6M2mBjEmFIyE7twKlBktFX7e
	 AP6nuniBTmdfmkMBX0TAJTrwjqsaChsfICkdxK7yct8/1J1/mOevdtdbb4yZ0slTxqQD3
	 z74e/cdda0CwMv2/poxhd1wqdbDZBB5l68+EgUTNXEfXSw+NYftsrfF2ZX3QzBXReVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dj3sbPEZZKUd+FF96vq9kVD2ldG1PnlpsfSFojbtQ2A=;
	b=b8wH7xR7UaG8FFVE4UcDgTqnnFJdKzIpAUwz06S1bg/oqYVfzJTlTFCfpOcPN9En5MES
	 2P50toxEXZ1jiCFrIAXwvC0DPfkDhS/Qfq1ZQdgq50F/z+X+oq8oNI0AQ6Dg+t0Zh6NLV
	 /fJ3heCG9Pm7lHtehwyRdkS0BlWYSA6S/1wsT4GxkuNaPNKo5tZJPn+yCtd23O1qatmw8
	 or9yyHkw81rRuYESkgyLdjMs0Ur409dHSv2FkkU7FNevUfMFCu7eHMpfUqiwvK2LxLRJY
	 psqrzaXsWel2xlbKfXx+pXyhfnam/pf1O7HUCYhkvFBkf2kKYWcENPVHkaDs6MdkANQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J0Tg4yOB;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D441F606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 14:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D441F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J0Tg4yOB
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-924824cbf5eso47248236d6.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 06:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798295074; x=1798899874; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dj3sbPEZZKUd+FF96vq9kVD2ldG1PnlpsfSFojbtQ2A=;
        b=J0Tg4yOB0qRx+b0m/Pkk5rzw/LDfrKt9kBUEKMJFPemsH7ND6ifELgrglEDQWLPYt1
         Nbzha/Yj62lZVjMVncPb0Oj5Pdr79gUpRiOJg/xEqrnT+ngKa1FNnSsSLc+WFNCICp/9
         cSYPIkFQ5C2mCMN9x/5NYpbUp3bB3N/jlMPaw9uT4K5RPfrQile//nwpNTC390dFJclQ
         oqSVPhtd1h7KJ/xlfqdQYISAm6Cpz6wL6vRanGMe36giT0ht1Izv7Ln5QKwm3KzHFHeu
         yA9zvjRWjQYWBHwPJahn8tYj6dsK9zSjAW2j/YrCnevFeVKdNGOgZ0npf2dVqBIkPG4a
         kKNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295074; x=1798899874;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dj3sbPEZZKUd+FF96vq9kVD2ldG1PnlpsfSFojbtQ2A=;
        b=TmmDOLixSH+FXyFtHn33wgzO07AO0KVx6bR9ojbTowX1/2YmBkNSgVx3kU7OnpxyX6
         4iz5MdRT70sPaqJgbHU985mHeNXbv8xnoJnyBcbbKQvHI9eQyJ0jZ52QZkkzJII0AflA
         DCpIneTeMxWN+t9Oj2DHaAZ0KNTBi0YPsQbQwYID8yaGV0ae2vl6JE3jT00qjSv2ww2H
         58oVlVh9UDuU8iZsbrg7tLkV6rOR8lmjRRlihAHZLudkC+evWraxGWp055QfTHK6PkEk
         EoFeNCQEC0VaMoGqhP1YdkgxspGcFEjSQxIfMIYPcWtzuJoa9ObY2kgTI4im6zp6fGke
         2xdA==
X-Forwarded-Encrypted: i=1; AL+hErH8awjnq4b7on+JcZ47JJV1epcvk+jPTqEV97ub1SYcAco2tLW/GiA88ifVpuKWiDVF+rIW5eKPI/Pw7Kr/@vger.kernel.org
X-Gm-Message-State: AB4q+uE5MOxQaZaoIYvG/YewReLislqfXYRyzbp7z5Hh8ON0CnBBMU/c
	G+zCKf6R6fXkEb8B9VX6cWfxkZTVrPJk16qERAFfPhAFmcyJec1W6QP8hn6MtdPBD9HTdNqkJdN
	nXOi2p9AuGQ==
X-Gm-Gg: AZFdTZe0qkISBc+WGoavx5rxPZujTW8HfkJvdKE1DpiGIoisNu0dCkymnyCh/nVi3w5
	aJilb3Wr2ez3tOA2fymTYDNUt7M4JTGRCazScGNlRxvJNx6dWyQutQGlSgXSVNLNRkbU+Fk6uIj
	EfgEFGo4IRiHSZ7lZ9TYu9xL/8qH7KPAI6/yAFEwZuNKZ1wftYRFSQ/5IOmN4Q3+ItxB7CH27Am
	k7oAzfzRNti5k8/+GsS5o/tJB659CLI7s4QG0+B7xWaSj4EGUINWsG0uDxcMoNU16oNhyqsAA5U
	gPIs2BRzM79eadDqQJmoullxF3Ttg1hPWI/942Fh8b9RK+jlvJ6NV4ZC0euZJCzJVVdBoKsAOae
	pun0NMs8qjFT5kKwN5NsI0r/USIazW0iImbOHKkmVaNvGG6/yF+3bfXiET1eHNRxyZ6o0Jbr4xv
	W8A2vZB191KwVhk5As1e985LrwWnWyVihS5KBoFP64KYYSsJOjRXq2D/ALiHr9nR2SjhBgGQpF7
	tj8lG/Kyl+Am8Tq1GLWWtuyPEGfcWUfoRcD937hC2JyabfxFDsWsDatmExxOiOcMHKsAOk9WC7Z
	y/I+1SRmDTVNzAortuHfAq1UIGc=
X-Received: by 2002:a05:6214:8348:10b0:924:9e7d:185b with SMTP id 6a1803df08f44-9249e7d1a14mr158397056d6.24.1798295074669;
        Sat, 26 Dec 2026 06:24:34 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef423d7sm182383556d6.36.2026.12.26.06.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:24:34 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Aleksandrs Vinarskis <alex@vinarskis.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: x1e80100-dell-xps13-9345: wire touchscreen power enable GPIO
Date: Sat, 26 Dec 2026 09:24:30 -0500
Message-ID: <20261226142430.6112-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <js9cgnIV77Amw1Mj9LiufOPQ19bKTj7P3x5uC6gaRpK84KnqEkIlMbhIUfXR32Ik7atr_rg9k-BnUVxuBKIJOxEjM93G1w7aiAYCmRU8bg8=@vinarskis.com>
References: <js9cgnIV77Amw1Mj9LiufOPQ19bKTj7P3x5uC6gaRpK84KnqEkIlMbhIUfXR32Ik7atr_rg9k-BnUVxuBKIJOxEjM93G1w7aiAYCmRU8bg8=@vinarskis.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Alex,

> > +		regulator-boot-on;
>
> Is regulator-boot-on required here? Confirmed working
> without it.
>
> Otherwise,
> Tested-by: Aleksandrs Vinarskis <alex@vinarskis.com>
> Reviewed-by: Aleksandrs Vinarskis <alex@vinarskis.com>

Not required: gpio75 is dedicated to the touchscreen, so nothing needs
the rail up before i2c-hid-of probes, and dropping regulator-boot-on
also avoids powering it at boot on non-touch SKUs or when the driver
isn't loaded. It was left in taking after the other fixed regulators in
the file (and to avoid fixed.c pulling gpio75 low at probe if UEFI left
it high; though a clean off/on cycle via off-on-delay-us is harmless
here).

Thank you for testing it without regulator-boot-on and for the
tags. I'll drop it, give it a quick boot/suspend sanity check here, and
send v2 with your Tested-by and Reviewed-by.

> P.S. Just curious, was this tested with or without EC driver?
> I wonder if EC kills power to anything else besides touch row
> when entering suspend.

With your dell-xps-ec v9 driver (I sent a Tested-by on the v9 thread
with the breakdown as well). Adding dell-xps-ec on top of the
clock/sync_state baseline took lid-closed deep-suspend drain from 0.78 W
down to 0.60 W (-0.18 W, 29-min run), and adding this touchscreen patch
plus the qcom-rpmh-regulator initial-enable readback on top of that took
it down further to 0.435 W gross / ~0.37 W net (8-hour overnight run).

So the EC isn't cutting the touchscreen rail itself (or the unconsumed
PMIC LDOs); those savings stacked on top of 0xb9. I didn't isolate
whether 0xb9 gates anything else on the EC side beyond the capacitive
touch row.

Best,
Liviu
