Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798084026;
	b=rDHlPXozu/K/BE7PiIbLH18Hr79hVJb6kDalf2bhjmnyv5Kab+jUe+YhbuKeikU9mHhU
	 omTBJIoAtYs/hmke6zpmV0QrzsZ9MGytjlnshzrLu9qRMxRz3IN40+CSVGcsPIO5hrlLw
	 xZmK2/dOMU7qVCUVB67JGE2uGX6qZFqNobZsmAwIEWWR7uIkJ652OZkdYvuNAn7QA+aAA
	 1bYsg9GV1Dz0oo8WLzKJXATTjGbQ0SD3fo+vlaoNl1Wa2rPGCxQexKJGGcgzOIkYemg2y
	 vXb74gBaHJYSyPB+z2yG26VtjKqewCWPlmUIa+P60wdQFTs+GwerwpfGeouGNc2tEig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
	b=rgq2ec9XMJIWJ+C/pnGhOOXkLCHSbEqHbi0rZiDD0y6YGNdAECEv9aCk8FQ4NV2Y+MI6
	 NPfciD18WwkjeoUnbwvFkLh7tMrKIA4BJTRojlg5iDbGUa2YAaKHeUannuF/SqLJNRmk8
	 hSq2meJo53TOzQ1ywJd/ZH7XZaLpG8gE8HYIfcDQR/1ZUz6Ugtnq+0olZUfymwdpMyv21
	 BbSh/XEEiDRn3r8UNNQfv3rjAGc3M5X4l9h2UW1dD6JpqTlgqKzJuddWhbZlTZWy8bJP+
	 jHV2nbiObL5lMMD8UXrj/vcx6TLBftn7F0xuR0f0BsiWA6qpjWLbEPhoHZD1E1GYHBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=enser.io;
	spf=none smtp.mailfrom=enser.io;
	dkim=pass header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jCOOWBw5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C47606A333
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C47606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=enser.io
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=enser.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jCOOWBw5
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67e67cae1faso263890d50.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 19:47:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798084025; cv=none;
        d=google.com; s=arc-20260327;
        b=P6evPvyxANMtYu+Y0VeCRbkKV2kxOKRezKak7rBVt1QDLG7RsrvtfjdjBPRpMp7qnl
         8H3/+UlF9wpFSe7t9sIBOmkpgkfLRg3EEld1lK14pQ4dqTQeXLvc/zHATUqkdhzOo07l
         kpw0jMcMpQDp5rppBRcm0+S/8Adc6rygoj4u32AinRPgHFln5wm58bjkXUptZLR265nl
         1QIuUUgABjsNgn63uSQNaYCWRDkbeTHLn8aZ7MzzXecrkdh16XQqKEDiSgR7s5jMu49G
         vhlPpw1FJrHe2ZwcmrCOz4ayLf2AxoSsyNz7/FbmQ7XykqWMrOevBmzEAEIS+JWYRJLs
         0/Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
        fh=kfIZ3ImF2mHuAnZDG6/GF1ealAjtwhOhVIw8w3P9H/s=;
        b=koLsjlFZlQCTkBusNUCEmcnyjt79Cv5V+XD1SIcgnoo1xrKBJBtmOv03+tXUrN1pVk
         DbNzL5AawrTehmvGeaOh3utLeRz/wfu7srOr61vwbounqqVw8Dk0LPbyMOh1Z9Hyh4Ib
         7/a/iQZwW+9sLIAarRs5Kqpc2xXBdTXFVTq4ekc9SXW9LCgmTJ5KcBa/C3Idl7RnuS+t
         v4ej85/c/E4LLkkvZesTuQRzqkBSKvhuChYQDCOtyzgFpkYQt/XM3+/fobDV++WyyH3P
         TPZwcQ504HZa9h4leYRkK6lHIRKRZ+BNzDFqpLHCeLzhAgEc3VJeOFkKJDNZEqctLImA
         L0Qw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=enser-io.20260707.gappssmtp.com; s=20260707; t=1798084025; x=1798688825; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
        b=jCOOWBw54gZsM7pquCc6GUS9tBnjNr0vuBtynJN5EzXa9CG/CWpzsI1+s3wL4oVgwQ
         4WrQGqMB8/X7HUl9ieh1V5JkrVj6JTaFWC/mmQQ//Ml/IPGvSkQ8apemq5Ii53+RbTAC
         IkvfpQavfDsHdEOZDZWtb1HYMci3TeRlMLwzlfyVFzbJsMl7Lzk9/vK8U5efLl5kBYUA
         NXIe2wncmHcHg1dR9mwGLgNPsYtcoC+dFzaODTAApttRoUSxIP37er2rtGFOJpyy9i79
         2Gznbf3pDVA7FGLlyFviT+duma35oxnWMOzYWG45VxVN6W+RF3Xkwt++jZeIyC+w09Yg
         gyDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798084025; x=1798688825;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
        b=GMfcXtRDSQ7AteOn42wBoftcenE8/gIJXe6cGhLguSfFk21vRmNBViWgz5ioGPm1pC
         e2s3LR9VH2DR2T5ed2bhcYMxYIJvUZ9TbrGUC0mVT3kLTceB1Im718HHHGFzK/Pb5+N6
         8Ju7Ap3ZbKnnjpJu6RSLzib5uasbO84yRzqczkjLvHqs85+BK9gZnVrlumc8HBCy8spb
         IypmkGu1V6CtsEg/KTqctx+1AsoGU9ha6REkjXEcGD2izmQ3CHbzrx0noQaACfQv8DEf
         ajmISkNE4l5iX1m+vTeGNTF+HsCNtk94SDnTZ0Ibw9mh6iBP36ousx4suMlAjjDg3w95
         C8nw==
X-Forwarded-Encrypted: i=1; AL+hErEfBTVW71m1Qytqq3+THPqwDOwqJJfqmHtRT6gK5ME83LCDQID1ZaZQ3eeW+NqFa8O1iEm8Qsn3NXAHgA1Z@vger.kernel.org
X-Gm-Message-State: AB4q+uFpzPrx+U05qVvcCpx/i5vwTZhMgZBJfcylMuZzZS8GdSQ88Xpm
	UaLewkR6BmpPvJaJLTheC2HmTNdTsyJee9PckaPvNDFWTgk1yi8AyWhZmh9ojw51LiW5E635LS8
	gffAKQ8fs15b3nNHM42r5zdIWnO9xt/67uH3/C0bWNA==
X-Gm-Gg: AZFdTZdFWvalZO+yhWndFgc+3gQ7xI3Lk5EH2VCx6peDoTpygM9YhyxZHd6nyv/WB/e
	Jt4g6VvEnrp2u3YL38DVRxJrDBk3KHk08/QU8+eK6maiA73ZuzNmunlbPQ8oLF5d4ZEPNvbu6jC
	HuzTkdEEO2LtheghsK0BRvfr1ufF+5l2SjA6y5fbwPZKPbQa27rQbZSaUOpfDkdtMYqd41gEgYc
	yK/6fsxkviGMdb5Se8EhURh1hsqsLuPK4z6Te8wPUfqYgJ+EA3p6oHXiixsQJRNykt4g7xLFHpP
	7goeletcd5l9UbC5Y+k6VbcFc5JDumpHOGOfM/S9VM0zwGvAiBDwRUSudpqLTdI9ehdC8oqpj+X
	b8d0BzriAQTWyhzlzp83224iVDwF3gJ5ViUIT76eiqhoaYhdGNhBAprHcCw==
X-Received: by 2002:a05:690e:4411:b0:682:af8:b44d with SMTP id
 956f58d0204a3-6820eb81267mr3102328d50.5.1798084025632; Wed, 23 Dec 2026
 19:47:05 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
 <nfasbkd2ntcfafyegafovkctwozkxyxih7r4dznfq4ygnenw5l@2alxhwaks5bj>
In-Reply-To: <nfasbkd2ntcfafyegafovkctwozkxyxih7r4dznfq4ygnenw5l@2alxhwaks5bj>
From: Erik Peterson <emcp@enser.io>
Date: Wed, 23 Dec 2026 19:46:54 -0800
X-Gm-Features: Aa3M54pvYt3YBjdm4G7VfkqVu8NBhYVB-_M5zAOnvx56f3grjuoBZdlxP1ylV98
Message-ID: <CAOY-3nDXGzxZVAJDKKxk25P+XAvS5xi134M8qng27YhcqCYRQA@mail.gmail.com>
Subject: Re: [PATCH v2 00/18] iommu/qcom: implement support for instances on MSM8974
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 5:46=E2=80=AFAM Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> On Tue, Dec 22, 2026 at 04:08:06PM -0800, EMCP333 wrote:
> > Hi Dmitry,
> >
> > I tested v2 of this series [1] on an LG Nexus 5 (MSM8974 v2.2, A330)
> > with next-20261221, your a3xx CP series v2, the GPU enabled in the
> > hammerhead DT, and some unrelated Nexus 5 fixes.
>
> Thanks for the test.
>
> >
> > Display works: the DSI panel comes up with fbcon and a Wayland
> > session, and it survives s2idle (with an mdp5 resume fix, sent
> > separately).
> >
> > The GPU works through its SMMU, but hangs under load. 30 second rounds
> > of glmark2-es2-wayland at 800x600:
> >
> >   glmark2, autosuspend delay 500 ms:          0 of 4 rounds hung
> >   glmark2 + mpv, autosuspend delay 500 ms:    1 of 4 (1 hang)
> >   glmark2 + mpv, autosuspend delay 66 ms:     2 of 4 (3 hangs)
> >
> > The GPU SMMU reported faults on two occasions, each followed by a hang
> > 3 to 5 s later. The first one:
> >
> >   [ 1142.074228] *** fault: iova=3D         6fefc00, flags=3D0
> >   [ 1142.074285] *** fault: iova=3D         6df9640, flags=3D0
> >   [ 1144.944635] hangcheck detected gpu lockup rb 0!
>
> Please make sure that you use the latest Mesa, there have been several
> important fixes for a3xx in the last few months.

The runs in the table used Mesa 26.3.2. One correction: in longer runs
most of the SMMU faults came about 1 s after a hang recovery, not before
the hang, so they may be a result of it and not the cause.

Thank you,
Erik Peterson
