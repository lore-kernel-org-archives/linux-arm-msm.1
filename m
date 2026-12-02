Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212673;
	b=qxzk3lvszfWzjQ3nQ3lV/RmP7WGFmKc86moYN1lAwbhmz/jLL9AdwDazVMe6msg6wEUT
	 kCFX1cL5e6184iYQWWlsoFdunPOYCoSK11HIgu+65Ik82WP4Ff6narJmKGX87kgMuOHCJ
	 2iBBVyoSQ3ZkBV9qEauePui4Rg4b9WRqINIEBiaGlMZEh2gYZK55nRDepw3Kk8Qd+N8Dy
	 CDCphuHSz4XIxTu5dz03sPyga/nJq3dTWIRALRqWdFuP4awRulkG9Vgqn+RgsjPDGQEGU
	 cp2nsVM0wm5a9PZr+5LPxPviMni/2zhTuvYRkdXZ81E5z1ZIFpTMjcD7wE34JZIgXUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/6piv6mywrUQ13x1dEpRZyAs5gQLB1OZ7R/glDh7Zzs=;
	b=j/fg8yR/gO5OtLA9L7bPrtJj5PtY4ezVuZeAcwjS4LWuqqFVqlm8KRfJhfRYUhKxJXDJ
	 d+ygH5FlQ/utbBSEKekkW5SpARQ+455Iycno/M2Uz46B7BtITkVt6wJU1yJG1wfu5i4H1
	 SWVBuaQiQqf9KpgQmeGahTmfaE/mwsIzkm2hz7S4Qcf47kTgySKnha6UqAksxhe5FOlQi
	 hc429gYrZFrnPh3Gvp+I3SJIlwvurXQaHimMEyfOqLgFk47OOsSS+sqfIlJNU3q3/Tq22
	 qYDUVBm4Q81o7nw0trL3RSWwws4M2xfE4OUbOv1FcOAILg0Iv90m2Hu2hJWIw64D2kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uIcIJwEd;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E3C606A327
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 11:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E3C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uIcIJwEd
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-387362aa672so97230eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 03:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796212672; x=1796817472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/6piv6mywrUQ13x1dEpRZyAs5gQLB1OZ7R/glDh7Zzs=;
        b=uIcIJwEdZEFGkLUpTOazpE5yjAXIhX899kmGmo1jYjld+BVA6CxT/1GTKeti2W0o3R
         h+z1gBBXUlvRqT/H7IcaLLgw56avXGNOLzKhlrKeI+nL+kagD2J5pRbF7Zy8GAb/wpkW
         hFMnXlccu+aI79nC46TEMSVogpXPFaaNrg7Hq6u3gtw91hsP2bPWHIq/vLciggJvaZWI
         w92XqDu2XquiCsk47/IlBXfacOL8DvdhUoXZCn6Pj3SLob84bJ36dIGNU8/KSB4SIjTp
         elrm2xSAdPLHIU/mHBFjN6XqTAk6nIkWBs2Gaw1Z5LTkK88pul8Q2210FiRuk//1DyEg
         khNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212672; x=1796817472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/6piv6mywrUQ13x1dEpRZyAs5gQLB1OZ7R/glDh7Zzs=;
        b=l5DuVFUZMTGV2jCqrbdTJWTFETg0UIcyWQjrwxsmF+acz/V6gZtGWpMFeBN8bXL9mZ
         KAnuc6anJuJRtohJkWj5Ats+dNmuVs0JxYHvGxT3utkkskRmgOBFKFmOf72emAyOeoNC
         OtmzWh6auzYoMoauLxIH3oeEWTp4SVOhO56CJxmbx1Lmx7TaJvBoXD8jvWyIzIEdxTrl
         s0G5uB6na2Mqn8LODyAKmwl0VxumXwjp7gBwiZcwebFPnIeKh5PNYdnHHMqhWOEAoVpd
         xPZYEsm/eV89JkvD98tmefwHQp99fhahw6Hwbeu0sm8VWUOI+czSURaD7uBadsKRqUve
         aewQ==
X-Forwarded-Encrypted: i=1; AL+hErHOkwyWELOxzwETchnWyUXl02AIATIp3lyfi3nzXa7Bg4mMwNhbVjxlTz0BeX4lyb1iR7TMO7uifL1N5NsJ@vger.kernel.org
X-Gm-Message-State: APuU4Z++wr2ZVSuSiUD+YW0AgpvAK6BuudhUxDY+rofALSBSyH293IQE
	7vilJnmnqNCan3j3g/EuPMyTi73GdgpUzxltopftazYslGokX0r03RE=
X-Gm-Gg: AZFdTZfbIOndpIi5pxtq486gE/F/27MJPH2aW1pnZ4FoLOo/nDIgPd7wmmRrGG+aJQt
	/5F2KfEPxoZuq6xq5S0LZ83wNjIBYGcHtEOP7PGanEIobfsuLyvTtn3H2kNjCcVmQQm4SkrOtdt
	cK31Rz2zCsSnB4U83C137z0pYlapgFtZl76jS0K8lEvzPnrHHyRolxL+v1MOamY4WiAbIWj9r6c
	xZUARJ7zAzk/h6IKII/gVmUTQk48p8xajBG1k5OSGnwL3rwHrA8RWfnOdDjQDduUQm/7sLOg97A
	OPtHSFM0rrlLjmt3zswyeY0cl5CzyoFTMtarO3LaAsEouCOXmeJagZu6topnzsSYg1NNiFozbw1
	u+p+TqiOEa2mYR67kg48cGacjjZD5abpqdPLtTCn8fC+D0p6chNm9jrxPsbPQ4fGpTdm28njlVp
	1vh8cNU4rFuOH11B8Kgwz8SaT5O7lUrubI+3O/V6zTxO0cTf8/t+BQcfhgkNVVqyxSpQPr+A90R
	cfTsqWkRDBrfnKVnLrrpi6fVOEKq3A6WeJzykgT+cV8JIhtX+RywzlimiPfQdEdDZr1mZ1e2ajI
	EusiynL/o3sspBg60ZxDgfKiUQTf5wwNbLz1RRJ+TXuV
X-Received: by 2002:a05:7300:c696:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-386c4bd8670mr25375087eec.13.1796212671892;
        Wed, 02 Dec 2026 03:57:51 -0800 (PST)
Received: from localhost ([2a09:bac5:3fb2:1a46::29e:b2])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm105317822eec.8.2026.12.02.03.57.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:57:51 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2] selftests: net: add tests for the QRTR socket family
Date: Wed,  2 Dec 2026 17:26:28 +0530
Message-ID: <20261202115642.255726-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aw_iRO0E7odGeg2I@fedora>
References: <20261201104515.45339-1-muralikrishna2444b@gmail.com> <aw_iRO0E7odGeg2I@fedora>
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

On Wed, Dec 02, 2026 at 05:17:56PM +0800, Hangbin Liu wrote:
> The commit description is too long, maybe shorter it?

Sure, I have shortened it in v3.

> We build qrtr-tun as a module. If the user hasn't loaded it, the test skips with:
>
> 	no /dev/qrtr-tun: modprobe qrtr-tun, or CONFIG_QRTR_TUN=n
>
> Should we try loading it inside the test script?

Yes, thanks for catching this. With the module present but not
loaded, qrtr_endpoint skips all 13 tests and still prints
"PASSED: 13 / 13", which hides the problem.

v3 adds a qrtr.sh that loads qrtr and qrtr-tun and then runs both
programs. Run as root on the same machine, everything runs:

  # Totals: pass:12 fail:0 xfail:0 xpass:0 skip:0 error:0
  # Totals: pass:13 fail:0 xfail:0 xpass:0 skip:0 error:0

I will send v3 shortly.

Thanks,
Murali
