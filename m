Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106120;
	b=sbZbJABZIY5Qek+USw3ItsSmjrmHRTMYGozktLeK1hPPHjxgOYX5pwtXXJRsObF9BZW7
	 DvXRhSKj9CplJOPWj/u0nIPw2gYgS1/O8+U7RTB919qtaI6Gvrz6r4c0JyCL1nV2lS6OE
	 j8MLKoYLEvHxnhFvS4PnahBMjvscV21FIaeVRYnvFgan1hxonlOGTTNwIfqn83ifCCgwi
	 i5qsjPuSsWjZ7GUqqrL/ZiWCn26XRZJvXgbZIW7eTThDu1bcIAykOCJeSJ78DGlKjwpjE
	 mpgzqM3DeUpoNJPeJjODJ0aO8bgFIGz/ovAwwfJ+c1IKwAoHml9G+uU7qgFq5FTqlMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wr+2tCVmc9xb/Je76QbsIVK9poYVDRByMxY0EaLcr3Y=;
	b=jS3Govfp0AdKboPG4CFayrlEiwDby/WxVVJYEWHEDYesPfZ3o/vi9AzYnkrwZn6W5jfo
	 LoAAcyxJJY0RlVPHbsB3P94qVGgwx7jMXlN/m/5426iSWSZ6Tn2up4tzZ1LJvp9z+DT6H
	 tY3qKoou8IGo0uv1gyW4UKJCt7KPz9c9sh+bbX5WyVzWwOgki95gZw3E1E3lBa3Mu0BO3
	 VcAhwJRPtTfDaljzpaTREUHlSZ6e+kNT2HNOr20KVc63RzJ9QfGxt16sX3ONaAI/mXudT
	 lQW4m9EYvw1Va9CuPDP8zIRzx3eyhJ8ZxU7Imfn2XSZe/L4jWLKGUBCqvMXjdlruQog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vlz4luck;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E79606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 06:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E79606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vlz4luck
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9495e8ae239so1246362085a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 22:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796106119; x=1796710919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wr+2tCVmc9xb/Je76QbsIVK9poYVDRByMxY0EaLcr3Y=;
        b=Vlz4luckf9Y69k1Zi/gF2reZlPfzYRFkNbm3adPcGcy0RtSJalMoU1CVbzdnRbnSup
         IDjzqWzhTfSv/iB9WnrKMr39nRxXiwBIDCT12oinIMTMaV70Na073x1r/iYpmhHMI6DY
         4JH4rrbt+bjPJ4bXPxiQl6notigrj615zpKFgA3iWJdv7vzPB9HUM1GFjHRLxIg89tpt
         liwC74W5Mcsdw7U2mdRq3jFujKXDQWic+2jpGtkFOoCb/zUyY+qbt16IDDNV9jCRYeMc
         65v9mpLs7fGVYMHXso6He4K5IPUxXTloUIj9DEMdVYJOqjEhmkOmeXVBIhuLA4WFfTrP
         Uz7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106119; x=1796710919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wr+2tCVmc9xb/Je76QbsIVK9poYVDRByMxY0EaLcr3Y=;
        b=XcUUbW6ggv/BcGdaI9wkkMmEPHkXL8PTJ5nAzIkmKfFy+RqzjN5/sNb2do6xJW+2R6
         Cmo++c00LJYp03IYU6tGYRBCnNHkSIApI7YaplpWvPTEYVk9xgZXDjGc9tAXrd8aJQjy
         i03u2qfDpWopW7RX9r9dqcABO0TQmIHt6I0jgOYkeZls9M0gLvo8PhPOKSnrn1yigkn7
         WqzdDBUQYxF/48SqXmlCLtfH2csncK7EEvUSPco+YhZMy3LgaXZtfF5dCBDHf0VwI6+r
         iWQ6JXfHy51TCiW3Pp5J5UNQERcEaE+HMnIsADamFLX6sszTts5byHKVtRYccNqLxx/I
         Q9CQ==
X-Forwarded-Encrypted: i=1; AL+hErHHehJw7r/RJG9JNTsqkkQ2URlZfMNCGkvvMcds3eVLIn0b0QUpShDuwoeifbl19JFUJxiPYCFqIAclyY13@vger.kernel.org
X-Gm-Message-State: APuU4Z/ODpKWQaLpZjhONpAaZgm3/8JeN26J98tRGH7vccqR8RThab2J
	ONfKtJiYg93e2eT7ODfJnXeMOTE5DT8H3hc5KiAballg4be4ec+wZOnAew3LO/Oq2yw=
X-Gm-Gg: AZFdTZehOn8oYQO+/ODaHVgRS4ovnJlmQJ1h+ywL4RgijRuWNEC0Yv88ej0zC/cUZPL
	itLFlE1cVwq/CPyr8rQfUEIEDK5xQ+BSbKb0qm/U/ZK4hidRV4nJ6XuNMZz3qYhsYPQ+NDpeHNm
	xhZBSdFjCeLMUDjHCJG/0RRpuS7TaRuayQB6y6aJvgXTQ6LVPnokKyeXkxfwatuUCtwFPCkanbZ
	L8C3pJJhX6t6O5mJ2VGLnmUCZm1vUd55hsvcD79cfZ6hKoSZ1J5ypf1TocW97G1PdekkAvacLbh
	ZtwBOxr4m5DB16BPtrDZTmtueVvyiNLxfYEa7RWflu8TV9/dN7eRWwSWzzNe1R7SYa2nWqe0cdS
	Ev/7YmEw3oc6ekDqZSw3s1ctrQ85TABRP8jEfNfCW3i4a5XdIW203fiZX5CARqXkHiodzyDAE34
	SMoOXRhUX1aMdyWRPLc2jvW+YfBKYnsCPzx7HSPcM8roleA4kdDfntBrBTmaa1YViQDgNyYpQUg
	alwWfF7jWHeZvbJ/HJ7q84Ndqx6vXBTkMJIv+5WGjNVNNyyZEbRKyHDdvBjF4/sH/PrwkI0YsZE
	Yn2uUgKR3LBz7FqYTmcEdlnMa2+4fq0PqjEl3LKEhcC2RaxkDCNpfsez6P4Kee3cqBHvadZJYqY
	gWNaPqSkVgUiXvlZe2pIYDx4hl5x585qwmSZHljObXa8gt/s=
X-Received: by 2002:a05:620a:1725:b0:93e:f931:a886 with SMTP id af79cd13be357-949bab0ee9bmr6806669985a.57.1796106119323;
        Mon, 30 Nov 2026 22:21:59 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0189dbcesm1698986085a.13.2026.11.30.22.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:21:58 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Birk Skyum <birk.skyum@pm.me>,
	Mika Westerberg <westeri@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: Re: [RFC DNM PATCH 00/15] Qualcomm USB4 host router
Date: Tue,  1 Dec 2026 01:21:55 -0500
Message-ID: <20261201062155.1264654-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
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

On Tue, Nov 24, 2026 at 09:01:29PM +0100, Konrad Dybcio wrote:
> Said state machine is an attempt to tame the delicate clock setup,
> which if we don't get perfectly right results in the machine hard-
> crashing. More on that in the big comment at the top of the driver.

Hi Konrad,

One data point on that from Hamoa, in case it is useful when the driver
gets there.

On a Surface Laptop 7 15" (x1e80100-microsoft-romulus15) the SoC resets
about 50 ms after the host router's USB3 adapter is enabled (2 of 2
runs, either port) unless the router's USB pipe clock has a vote:
GCC_USB4_0_PHY_USB_PIPE_CLK (0x9f0a4) and GCC_USB4_1_PHY_USB_PIPE_CLK
(0x2b0a4). With dwc3-qcom bound and awake their CLK_OFF bit is already
clear while the enable bit is still 0, so the status alone looks fine.
Voting for the clock before the USB3 path is enabled removes the reset
on both ports.

This is on an out-of-tree stack (Jim Martin's Glymur driver extended to
X1E80100), not on your series, so take it as a hardware observation
only. USB3 and PCIe tunnels both run on that stack on this laptop.

[..]
> It requires
> loadable firmware which will be posted to linux-firmware soon.

Will that include the Hamoa router firmware, or Glymur only for now?

I can test on this laptop (two USB4 ports, PS8830 retimers) whenever a
version of the series covers Hamoa, and report back.

One correction to my mail of 29 November [1]: the time I gave there for
dock USB3 bring-up with the host retimer scan skipped (2.45 s to
0.96 s) did not reproduce when I measured again (1.36 s to 1.22 s). The
drop counts in that mail stand.

[1] https://lore.kernel.org/all/179594959805.39844.8246716936546308802@gmail.com/

Thanks,
Felipe
