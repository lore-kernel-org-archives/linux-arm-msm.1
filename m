Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472244;
	b=2Gg4P430rwa6VZyzgOS91L/n8ADLlg1L7N66Ea7XvhbnkZIxxaKLcuIwnDYU6g5vi3N1
	 l6LYd7n0fxX0LWiNvf5h4KA288HrtBBlyi7VzKAOr60GQxB3aBDpMlACX3g/m1b22RkFw
	 7pybeu2gvS6Dusr92zTr/5bpXyr9r5kORnsOkLrDyLeAPa2uMEJ/H3XKquwgHHh/owzxR
	 hFbt0Q3Vfezy0LaLOua5r/SAfYtVWkZ3zkfHKD8utEVodNR9wqNt4ZGeVhEw3w4IGNHJ/
	 Z2wEkvCAMfe7RrcAQbtxmDxaOx1Ei5TFB8CM88PYU3rRyo15RpGzPyksU9IGC0Nta9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=PtueAaZ5gEooOs7eu19EXGqqEo3JR7STcFuizgrH0hE=;
	b=wYlHPr7bX/VzjllBED/YEI3ZAdhm5ZrtdXaTXvkylSdkwtMDtcpl1CatS2xNXl4agaiz
	 Mnz7ZAA6uYEsb16RTKmzN5Z1bPxT0eZx6l2GuJEk4F2Rrl8zJ9UrO6/3i34CskWHu7TFs
	 wtf6Byp10ge30CRVPhPXZD+fY5V2lwBVC5JZfUce/B8hqMU1tb/VyB9pVoLg4eGaHrVZw
	 lUWwusxZfXDBk78PNIyCPQXf2QsKC6JWp711ITAQHmJWw5d4LK80LH5h+aMKn9e9Vtt46
	 RZfAQK9LApKpnUGeGvpL+6B24MYTIThH7rCDY+B+lMbSJYR6YRIOjmhXNPt9wolAUUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anDNax6o;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A76606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A76606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anDNax6o
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386ab9ab619so310521eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797472243; x=1798077043; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PtueAaZ5gEooOs7eu19EXGqqEo3JR7STcFuizgrH0hE=;
        b=anDNax6o/M3Ss0nBh2Pb1eo3qMO+kcglpzZYESt0AqINhdSVNYhEGiP7nncXIussHK
         wsOGZJGqBAJWVnV/NJoU4tEMgPXuuJQ4DO/jA/SF1S8G7kxKX9TJ9ghgcT2OXVcELJEu
         BJ3JzMlz1uY4trVVzP9O2p2x17+ky4noC0UZIXO/wnAVnc+xq9KlLi25kd+fpMRxNTpU
         Dr70uqIXg03eLQT6OgzSGH7k8wCSNpkK6lEY1E6Gm+mQzu0v0gVK5V7iVfM308bBdcBx
         O+LUr2HQQzbctMt1E2Z7EKSgSSU/o9ph0HVstklmrZuhkOk9YHyqu0wgudqY+E6ukBOH
         7Cag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472243; x=1798077043;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PtueAaZ5gEooOs7eu19EXGqqEo3JR7STcFuizgrH0hE=;
        b=gNYxkRaEMBx4iK8MXFBIv+Hlp0mqa4RsbM/E98DJiTmcrmDHy0tv7Q0lds+iNC4d+j
         VAFVWmqM0TNKvqvO9c2n6voJu/mlNjAEu2uVVLiEqbemjfaygg4NFAQZaSrTMclwOJDc
         nXe0oh1ie72e9LJwDGMYBT1c7lTDJSQJbHG75NasKMnZk6DcCJ3cgbDFsJdQYKkpxwK+
         6QQ874IiO9Zdg4dMYOkNGIJW0F3uQ/GoaJ/pt65pHtvEJ5lQl798vj/QbGO0qZzIBpVr
         58QvtEFBrQeGsB7n3i3j11KdkrgJ4L4cG4nebZprSLwXXQSsZDiZoAJcrJrLrPmbLwgd
         Zqlw==
X-Forwarded-Encrypted: i=1; AL+hErF0cgXpoijseQyiA4lKzQoRiYoZ6STv64fHl5fbZ9ESmQ+37bLWmcG6fFGQn6kzvdl4VAoaiicxfRkdDiPN@vger.kernel.org
X-Gm-Message-State: AB4q+uEPct3IsVOGti1R6bGCs4Q2vST1LVVL5z489ucPtDagrh/8XFLy
	7ChJzyxivPzuqhz9k6WjeUZiAuqUPf4RDDAwPEd0cjT4LuPkirVV0G27s1/v7D14Plo=
X-Gm-Gg: AZFdTZdXJ7L5SlB9qqNCOb4UOxnZ27g7cvAuQbYG376PFZGarv3TJspLJ2uqEytUCkr
	T8Il0XN7bCPsZfKGoYuvQvv1ABvs3kvYuCVsIJansuDddvX8VsPO3YrYr7nRaKXK03hgrwo19gc
	ShLpB/wbLZH0FbeP7mcTL2Vb7onh0U/6zwEVNLgCzOiFbCz4Nd8YObu1pKDWb4RIKVkIqM+34P2
	aPtqA7Lmvr8UErPlOf6KIilPxKVPHFCzM2rdZHkzucsYxBFzBMCF08eWaQNoFR3PZPNGp2m9yi0
	fG6rmEE5AV8k/Hq+3fccwVTVITTSJONCEHstwAKRQb8R5ljctioXsXG0E6NJzk+5E50C+UTcMVI
	gINU+POjAtcvReIeZAjoPNG7RGYgRGt3P5YFJvR/+Jgz2p/FZadruAQ04haMXcGlsAn/+vT2O15
	Nvd4YXmo0n3qUtQHHITYuseDAZXtDq8oOK6mO/T7XEjCBsidyNDZjHOdKv09FXhe9TbYx6gjEqg
	yIeq3gRR0OrtqgDNH8TlXEmxPuy8FOt57taaO9a5TI+6kX09De92tEXEthhD/nl0lnX+QqwbXFG
	Yi4WbEC7xFg32G98jQaI47+Zg0S2ePGlVb55gOSwSFpYd89POyHNeUDA5fooNdkkgjy1a/H1Rmu
	pOwv4GmHjSLLGcFgR0ceFtnob2X1s6JBexRXpCcosiWfhyQw=
X-Received: by 2002:a05:7300:3251:b0:383:600a:4577 with SMTP id 5a478bee46e88-38a72670a72mr199423eec.23.1797472243144;
        Wed, 16 Dec 2026 17:50:43 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm13976295c88.0.2026.12.16.17.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:50:42 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Devon Openheim <devopenm@proton.me>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Dan Carpenter <dan@pereq.eu>, Dan Carpenter <error27@gmail.com>, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] regulator: qcom-labibb: unwind failed OCP IRQ setup
Date: Thu, 17 Dec 2026 09:50:39 +0800
Message-ID: <179747223965.1071602.8750526143817866418@gmail.com>
In-Reply-To: <282f437b-7072-4e94-bc45-11797b254f71@oss.qualcomm.com>
References: <20261201070615.3115855-1-shunsheng1218@gmail.com> <64f2d219-3050-4b3f-859b-72f59231503d@oss.qualcomm.com> <179730043802.1585171.5132603990452092294@gmail.com> <282f437b-7072-4e94-bc45-11797b254f71@oss.qualcomm.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 16, 2026 at 03:40:41PM +0100, Konrad Dybcio wrote:
> Hm, it may be better to keep them then..
>
> I *think* ibb should be high on pmi8950

Thanks, Konrad.  I'll leave the existing IRQ trigger and polarity setup
unchanged for now.

I also noticed Devon's v2 patch for disabling the OCP IRQ while the
regulator is disabled (CC'd):

https://lore.kernel.org/all/20261215-b4-labibb-ocp-irq-v2-1-2cebe432aeb2@proton.me/

Both patches touch qcom_labibb_setup_ocp_irq(), although mine addresses
the setup failure unwind and repeated setup calls.

I'll hold off on reposting until we agree on the ordering of the two
fixes.

Thanks,
Yaohan
