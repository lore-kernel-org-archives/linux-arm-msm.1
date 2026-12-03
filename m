Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322986;
	b=W1hpnlg7Q66esdZBD4V0IKtWY6AIK5GEdUzQh0lzspx7HB7xR1nqTyXhcXNao1nEui2a
	 bfyod/broWNGT6FZkFpj87Tp5ApYmXebfKYCgLhQWtCAWNyR1B0pa7Gy1KVJHdiwJbAcP
	 fmA80aajq2gCY9K0QaS0WvA7jhEr7WwyO5Hog2SoHWrMY9kSUWl09H14Rfz+Wiv+l/ylm
	 2RpHJ6uB5V6Ww1guH+6+4deR1sxjAK1limXmVJcbu61RogwJ6l067TlasztKCHAZOjrbb
	 DqeIBf02rzWMKv0Sys3k6bGElhtv89vLLToVGASCLIHUzxf6x1FN1sKamu7Og90GLpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=cfjAx3Twi/0tjDBAnQRpEOj1UpoJetk8TOdDfxHTHf0=;
	b=tvyS7Y1YMonovkrjMEAWZL1a7o3d6IRGgw/8Sg9FoKojcvEf9JMTNuOLaQIsFat9ANUk
	 5Dm/xweTMwxRnX9mIgdakt6V4g1ezPOQ86qXDh6dtR8ugSFEIYxZLh1Gsj8lopE9gjZNy
	 0OW7xN+B89mJVa97OMX9/QgyjxHxmFgLT+41zQw2y2fgHfYVlP3ucUSN3tn1h1q+geBvr
	 OBuKRNuUpXWoy05iGOQA1ZlZzO2n6xCV3xKhsaghZLzfd6mMSoMpv1wq2Yl4h5lD88rxO
	 CaNeKvKOR4dSnanzpYd8dsX/dC/slahqxC+zcidfOKvTV8VSzxpaAqsz3PgVNmYCxnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jcQNfE+8;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCB1606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 18:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECCB1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jcQNfE+8
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so524995e9.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 10:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796322984; x=1796927784; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cfjAx3Twi/0tjDBAnQRpEOj1UpoJetk8TOdDfxHTHf0=;
        b=jcQNfE+85E98fSq8cER6Oh7Z7T1wJa6wqxQ5XeXVsjgpNc12GANW7Mb6pktnUpdIcc
         ohsKrwO5wLUy4+3993jr+p/Qq6pe+8/Ghmukhpm9/TNOZ9gvvAcwr0uI7utyX65Jfwuj
         J73KOjnCplgJ165Gq3QXCY2QxTNy5m+/foJL77aGykPhk9vELJ8vureo/B929NdH1Cfb
         5Bzhuw7AIaeJgBfdZlD81LbfI2IKe2Qo6vBsk6JUsq/nHtMADw6IewuptJ+Ixlr5z2Jv
         UpMUlDp/0/KSJtGde9Pvs7Ng0vEGDa3QC0kiSm8CfMonwSg8FdJ452ZlZueYiufNbRYG
         BM4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322984; x=1796927784;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cfjAx3Twi/0tjDBAnQRpEOj1UpoJetk8TOdDfxHTHf0=;
        b=Y8FRpJi5W3QSbvN1dLAAP1TJMU1eqaaK3PL6Hd5nrOcrWmchd8zSUhi8/cB7MYGnlh
         Dg6ee/l34x6h6a36cy1mz/T8xxFzWuKDcsQyJrczAOB1x5984QCToWsF0spY2AFVPckQ
         rRQb/J0WJNjWWrquFmWVYiu2az1+JLtOTfJKz8kyT/bRpMUyzB6bMGp2FJwdWaZq4SLu
         JpDe4ysptTgVzp33Brw3piAiCqDqXFi99/TkMr3njQtP2OtgJ+FyYNekUcU+2xrt/arW
         PCgkSdqaVi6Fw3NJ0EoTJ7gVcpDXeenNpFEysGnDrzLuTNRyyY66hWrh/cO6hR710BfX
         t6Qw==
X-Forwarded-Encrypted: i=1; AL+hErE5dxt+SwE+jl6z9jVpVJlM3rMsAn/Jw1Luc//jH+wbJ1OFET63Cj+m1VplL8P69OvJmi1V7/g7u+OugRfh@vger.kernel.org
X-Gm-Message-State: APuU4Z9Cm70Usp6DdrFXKwN6MUbF/vZg7tNAayIiAyJKwxdB7hVEe36e
	woMF236D5qYlIpqI2hSQNmNjfySNEZn6mBPIC9jx4Vh2O5ml1eVEvF5jSqFjU+OFNGk=
X-Gm-Gg: AZFdTZcZ8iEfSRZgnGHMXmFhSBpK8hQvppBkjQ+41cqBs9sCm8gfAcPfwTff9D72Sd8
	htQn8/tCDB3L38oEKDeHZoVlVDgaimjp5qtL0RVwa4dCVTr0oejnE7jlrjZl9oGKo8NeGropf+V
	ncJSjiG4lB2S/4Rmo0MuoopjyRM7+yy3KaAATXlg93YloIhX6RPzcYiIm7rtE1KZZ02KwT9jnT2
	2z2ZfFp5uN31ZpMQNnYk2CLK5UyNDYcpgeL08ln4i0kFlqlO5CE4iSWKrqouHlUzZPB+Bv6qY/I
	nuAtQrZpmccNVtXZYHYMyx4sXc2DJZrRS+J/kPHJKpJj0Oiqm5rAnwBjRyMHXcrN0/pnZd2pniK
	D+cyEMRoaOFvYQFWQAUGg1BfwU9LhgJLdwhYXLpJlWJ36TO2pFBi9UZ26yPwjCjlM9XYYEtIG6t
	rRWgXBvl/ixgkyex93ALfYT97I121ZH9r9f8SmSLTWzcmntR1OPYQpj4SRoGvPoWF4gbm5oKTNC
	Il9VI8UCugYplZ3hOOQHYFHsSnxBLkAoX5PTN3WllSd4+bsX0NSrpg67WGWZlO9UhhPNyXH9u64
	GfcYAmFgBpl4pX3atmrXSJYQdInaglhAA6xFsz7OxoA4M/At
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr951648215e9.24.1796322984547;
        Thu, 03 Dec 2026 10:36:24 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm104178245e9.14.2026.12.03.10.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:36:24 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 1/4] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
From: Jerome Brunet <jbrunet@baylibre.com>
To: Alex Elder <elder@riscstar.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, sboyd@kernel.org, 
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, p.zabel@pengutronix.de, 
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com, 
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com, 
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com, 
 marex@nabladev.com, changhuang.liang@starfivetech.com, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <2bb88b93-c4a7-40d4-8ea8-6b15b3875033@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-2-elder@riscstar.com>
 <179630594987.3767986.13646328260055227206.b4-review@b4>
 <9f9281b0-c3a0-4496-8a0c-2f2ab433e736@riscstar.com>
 <179631451873.3767986.6611381674974548207.b4-reply@b4>
 <2bb88b93-c4a7-40d4-8ea8-6b15b3875033@riscstar.com>
Date: Thu, 03 Dec 2026 19:36:22 +0100
Message-Id: <179632298296.3916230.15362587284010091131.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1156; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=ylRiWRrgmj4b2QWk89c6aA2Kae0kOy706/nZWeIAyuk=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC25abJa1wPqCnfukIB9ObW7svLPILWrvn6+S2d09m7
 S01/6rxs6OUhUGMi0FWTJGlhrta/J2k1pdZ03Vuw8xhZQIZwsDFKQATCZnEyLBQZM5G6ykOr7sa
 LzAuYvhlxSUztUa43Vij9kD/U+HESYEM/x1qpgeVnvn53d7pb9bksqBFbOIGv/4vOvJY6R1rGcv
 5LEYA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 10:29 -0600, Alex Elder wrote:
> On 12/3/26 10:15 AM, Jerome Brunet wrote:
> >> In response to patch 3 in that series, you asked:
> >>
> >>     Could you explain why clock PCIe and I2C that where critical
> >>     in the previous version have been left out ? they are not critical
> >>     anymore ?
> > That question was about clocks. I honestly have no idea what a critical
> > reset might be. I can only tell that providing an ID just to error out
> > on it is odd.
> > 
> >> I explained (as I did above) that I omitted unused clocks, but agreed
> >> to add these back again based on your comment.
> >>
> > The ID I commented on above is not a clock
> 
> OK.  So certainly on the resets, I will simply not
> define the PCIE and I2C reset IDs, which means they
> cannot ever get asserted.
> 
> On the clocks, I think I'd like to omit their definition
> as well, rather than mark them CLK_IS_CRITICAL.  But
> you suggested indicating they were critical might be
> better.
> 
> Either way is fine with me, but omitting them ends up
> being simpler.  Which do you prefer?
> 

Declare them critical

-- 
Jerome

