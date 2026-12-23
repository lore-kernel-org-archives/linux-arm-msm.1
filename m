Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797984499;
	b=sisx5bJt+VMCUM26vR5CsUzjnHV4Elhy0NgPLMzyRx1nf8vUCDJsle/QmiSXQiApPzpT
	 ef5Ntu8Pq8NiWK6pfdV+rU6sbEsU7vM5aY8HBMOiXUgdBzxE5RkmRt3mcdflBSCDLLNq1
	 9B6ZKULtztjafPw0oP/TdqCDHbRAha6P8ERULHq5rjWjAFyKj0D4QzENg0k3pLRIuZz45
	 lvU2NR11YLtsn9blWhoHlG8VWeoKi0PIZN5a6X+3wy3P30Z/ImPcZgSDqnTqtWUMsrZeC
	 RsqlhBFcp/aKTsp9Nt4TMINqlyUb90FNfX/pjlJRfq604H9k7GFyTP0PFSdhDqTItYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=KgPWQCviFkluY76a22UAGBIzD0LnTA3o7lDEXekgIIM=;
	b=cNFcFu4IwdcfSiwjArcwo/rj23+wiJ5a1j0EzxcI1N24FH1PJmH/1mrY8kLL3T63yUOw
	 ybBQkMOjpKh3aqccBDvUQQz1CzUTkZw7QGwVKNhOFzIGr3uPgwvV6MrA3QSBbEwTr9CPJ
	 XCv4LWHdvVB7aQg/ANjlR/t6zgbRFbhO3Otk5uEA3i8shj4wW8os6fAT/GF8w6jsY7CU9
	 GHkgP5mAJ8qU3meZX9BDWKftcChS3ibaTYFE/penwqrHUtiVv+LYTUWFYsThSb2Z/LdNY
	 /dBYd4LnHMQ+vyApjwJyVxXnLmKS0Hn3EY8DFPK/ZtOw+Xt0eEucsz+ixz2cz0GOlSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=enser.io;
	spf=none smtp.mailfrom=enser.io;
	dkim=pass header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o7g3FUFm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C676A606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C676A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=enser.io
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=enser.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o7g3FUFm
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-681d5c17d05so233726d50.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:08:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797984498; cv=none;
        d=google.com; s=arc-20260327;
        b=R++VeK2g0gnxbDBxEuciXfHva5hZdpnxtuAQE0++r5a5awPesPI/VuCUBpXaNYjYf9
         /JVUfQ2hc28JBZDj1SZH4QHwIJ4ZSXUX8/yJ1vwV5TXrgu3AiIUCJ18zYNkde9DjlHpp
         1QEJURNa96BvpSaxRnrW5aviKhLmrqkPenOmT1A97vNgr15vjvfmOo9dCIld6DXVUaCW
         nyGIYb6RYf5QwSGLUzotXqVVDuXbu/sp++N34A3ZQMy/9ru/Tp+ZdpHcWhNlD2HTmM6T
         p+L3cZc/yI6FUyTINPR4tzhRJ5lXZauc44I4x15arfbcoCXI19nV4ZYBXE+H2YF2eTwP
         erCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KgPWQCviFkluY76a22UAGBIzD0LnTA3o7lDEXekgIIM=;
        fh=M/KTUUwyHkFYfFYhS5moZ4kK4IHHUiqNnGjBLJuqhOw=;
        b=mCL1gDS/zHMgoA5PmAlnqvYYa/6nDZVR/dU+5g4Kto/M55DsDuHXuwCZVBihHARApS
         ZZFrCxeTNFAScT2/0YzarggV5fKKX0H20mBacQtopLMb7jv6RIEh121aO9SQZ0yzlst6
         jYOiBnJevMJZU4WDKdCv3IYnf7zgOQg/AJP9CreNklm/M2J3Fy7rqRg5K0omr1NzR7eY
         ZWGjPFvwGm2b9lkfEuE7Epd5o4gp//CPdohV/ywUy+o2m45TtvBBGzcU0Mo7ud+hMmmJ
         uUQF/zwirsnlzVzKXTXO7Fznwl6NjCGyj5jzo6HFajYsaH2uYMzao0x4bP6hEbwMQdpZ
         Jp4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=enser-io.20260707.gappssmtp.com; s=20260707; t=1797984498; x=1798589298; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KgPWQCviFkluY76a22UAGBIzD0LnTA3o7lDEXekgIIM=;
        b=o7g3FUFmuCMnOPTuZRjblDdCOEpoVLx7pBNArtvnNVxQJO1/Z7CWTC0nXoZeGGFW3s
         j8uK0fCZgvmeGBeedKECUMpTAYWqBejzACJV1UjVqdm3wapn5QIVNRkqvMJ88QkJMkX0
         TvYOpLIN6M2f+ScJ8b/hi9A2md/3XEXZ4ZEvb5be1/KiW3zJ2/37rigkQFx4+t3tRp6F
         dbypeB9QgZHlFoyFVr0iCNZC2KoBV2Qle9IJSNlNOcEGzuU+Vd7O2qoPhFEmQbkDvwsR
         g5kisC2Y1BLm1FsfoZqz4ja/V7dVBrVp/yOr88tG7iW7tpWuLYxYZ0X9AoTWjUeGQvBV
         GSvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984498; x=1798589298;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KgPWQCviFkluY76a22UAGBIzD0LnTA3o7lDEXekgIIM=;
        b=E4SV+I0n/1AvZ+GQMO1/ehKJpcfUr1OvIjCobm58/Wz3DMM1jnRrVvsmGnvay9xvZq
         RSVzNo6IfNt668IrI8RAmYkQ+bJqArJxwqgY2Ss9CoXpTjhuBEtkqFZWP4w4wnZ3NUuY
         zt1OOcJPKr1aoTJS7rMTGVHfNsMgoVcrGz0tS5FIbD9MhdLh4VGLw3tubyjgIVz2mkAX
         OQKuIjF+bTxT2nB+jjbSxPTXtR4jpp4d03kqyXmz+S9Y8x2YXXtDDFX8eESG6lWujwh2
         ta31nC3dPaaagNqdnkMCfbrt6WGn7WkNfg35JL60p2ZUALkiSnKYTZjYz+b8/apADlg3
         IkFg==
X-Forwarded-Encrypted: i=1; AL+hErEhsqFWz8IswAN68o7GwUYXesMldp9FqP8lPd3uuaYpeXbjc5H5fWQVWpIgFPgnBe/QQOcLv3QaEqI5LXib@vger.kernel.org
X-Gm-Message-State: AB4q+uGAt4oNxVJPt79rhtzxtgo9OJRrPP8uyKzl0TGDTc7FGQ/hsXZ6
	lBc1Dk9CJ/n68V0ajT40AyoZS0WXVkrrGLedlQ0EtXKzObo5CmsjQNhau3cXtwyKYC8cgwgNf/G
	nRcp9B4UKTQhAc7+KWar3Ih4lwzQXXE/I4eVttBVSdw==
X-Gm-Gg: AZFdTZc6xpY5m6bmeKWpec9EFo8Voc9GXGRPS1Dy10aSpiWAvufEEzGN7e17prh1FGe
	eOxwOjdMJ/+Ojzb9HE85rXygdhSSsLGyGOS3IgGtzx+dONXT8/4iwQxNQv/Qv9GasVn3clq28A+
	L37F+X3HDV72aTSGQ8GoPX1980CBpVGyWs1U2788lexi7r20aPlpH4vmSRk0+iheh72MA5Qv50d
	kQpaFgcB0Gra7I0ml+Uhlpt5IHC0p1G9K/k85Muh87lV/ywbkX/7paduTgpilXu4u9o9mOpcNUf
	FEu/lXlMFRIGuou6VuIaycmD0KTlo738jrGvp+YuHaabWBR1w7fF5awfeKZQFMqnfISAigRh1bN
	9qX7xlQAuraLbiad5BsG6p+dziAkOGEPcle5aoXPefEiKnx8SOHY7ChQR7Q==
X-Received: by 2002:a05:690e:488f:10b0:682:6f2:4cdd with SMTP id
 956f58d0204a3-6820eb75207mr1954160d50.5.1797984497656; Tue, 22 Dec 2026
 16:08:17 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: EMCP333 <emcp@enser.io>
Date: Tue, 22 Dec 2026 16:08:06 -0800
X-Gm-Features: Aa3M54rBKKWrZlr3xvWgb-YRu3E45XztbRMAdq3LjPXW27ZBvhzSbzOYQ36ik_s
Message-ID: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
Subject: Re: [PATCH v2 00/18] iommu/qcom: implement support for instances on MSM8974
To: dmitry.baryshkov@oss.qualcomm.com
Cc: robin.clark@oss.qualcomm.com, will@kernel.org, robin.murphy@arm.com, 
	joro@8bytes.org, alex@shazbot.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, ulfh@kernel.org, luca.weiss@fairphone.com, 
	iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, m.szczepaniak.000@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry,

I tested v2 of this series [1] on an LG Nexus 5 (MSM8974 v2.2, A330)
with next-20261221, your a3xx CP series v2, the GPU enabled in the
hammerhead DT, and some unrelated Nexus 5 fixes.

Display works: the DSI panel comes up with fbcon and a Wayland
session, and it survives s2idle (with an mdp5 resume fix, sent
separately).

The GPU works through its SMMU, but hangs under load. 30 second rounds
of glmark2-es2-wayland at 800x600:

  glmark2, autosuspend delay 500 ms:          0 of 4 rounds hung
  glmark2 + mpv, autosuspend delay 500 ms:    1 of 4 (1 hang)
  glmark2 + mpv, autosuspend delay 66 ms:     2 of 4 (3 hangs)

The GPU SMMU reported faults on two occasions, each followed by a hang
3 to 5 s later. The first one:

  [ 1142.074228] *** fault: iova=         6fefc00, flags=0
  [ 1142.074285] *** fault: iova=         6df9640, flags=0
  [ 1144.944635] hangcheck detected gpu lockup rb 0!

The other two hangs came within 12 s of the second of these, with no
new fault. After each recovery, adreno_idle times out:

  timeout waiting to drain ringbuffer 0 rptr/wptr = 0/1682

Runtime PM seems to make this more likely, but is not required. In
earlier runs without the a3xx series, 6 of 10 rounds hung at 66 ms and
0 of 16 with power/control=on, but another boot with power/control=on
hung twice without the GPU ever having been runtime suspended.

I have not found out why the GPU accesses these addresses. I can test
patches or collect more logs.

[1] https://lore.kernel.org/r/20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com

Thanks,
Erik
