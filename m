Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666936;
	b=IOxza9JZcTjkd2QKReG5PYw4NQj0rjDlCHYgFZPCm0MgZlzJcc1bfc0r7xMPixhKfac7
	 XHo12d06JYZKEk3bYfF2aauP6PVVOkN0dkKl/UDsEHGwdCIyWk0aEaedkgBOQ6k+Mn/5H
	 T6oR6Pt5faJTNLfFxev17fjalaeQNhd0gwPQDAdJrAuAnyqNaiQTE1v1pHgexswgPGfa0
	 XWhG2HuolBp4pX4fNbqEViy/yHDNkat20S+0MhFWRt+My7IO8t7fkBw04rIu+xGngrdZW
	 WZ/mSAR5/sjIyxeH+kKkPPhk8nopPT5GCbwg/hlMaphXPE82i2rG9ONbXwsVBK3rt7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CK8TJbxK0SRCNtjgyKOf3lsbRzxXQuZT0/MUkYr4514=;
	b=4ozr/q4BvQqwgKYP9VQv3lMikrZNY+lQQym62lBLBEv4q5ozvLIQuT6d6kL+2zVj/WtZ
	 zF3DSY+R+ZBcJCwD6/fMePMTod0+AEFI+T5Hm3Ph+i8kpUpMhZaIgR7bnpgFXYqKACapB
	 9tpNjimVW8xf0RjlYtAHNQt47di5SW6+9doTG4UDHEhhDN4B+tA0sTwje30OZCh+B4xfX
	 Fe4KMHqlYMYq+aXhjiJfzOP3dwdshyp2XL+msUGHex/zhd+PoTgbDEKwixB2suv2NO0E+
	 mVnB7QdoBUWI10QvKQtO2hqhJFuTK4mNZItkIc3MMjZDbPXk8bu1hjWQZKahx8bEwaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUrDXsYj;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00B3606A683
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 21:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C00B3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUrDXsYj
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9265cc57429so55375876d6.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 13:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798666935; x=1799271735; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CK8TJbxK0SRCNtjgyKOf3lsbRzxXQuZT0/MUkYr4514=;
        b=nUrDXsYjM+qLDRx2qZJlEFQlI6MH8+72tHrgcb0NO+TqZ3IAwTvFdp0jdjyqTclH2h
         M4e1TghrD2SXZmMd0EmntStejzz29/ggvpoD4rncd9pMdZafs1999valerJAcSt7bCx/
         7kSXCiW96LglLt7d/Xw9bRul+J7DoSZJxwp4VCJ4HTgeDngGtAtiTuI8Keqk7ZlgBj2h
         iEw2qdD+9EZcK1lY4uQZ2rmlKZXOXwbpnFDStlbrRQ4xSGs8awnxKBANQtGxTIP5iVDU
         W1M8QvrqgiqvbXPQZtGLpW/4TYso+7AHeRDG6cSJ2M7bCvVOQU4HCY0o4t+j7TNBL9Fa
         IwDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666935; x=1799271735;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CK8TJbxK0SRCNtjgyKOf3lsbRzxXQuZT0/MUkYr4514=;
        b=Io+FhMDbpEDm7lIgthjDCdKwFKGIqbUjZiL427FvRgxqd8+Qq1aNRhiWxY4XcQxMBI
         bGlM9zDF6+ixIA70BUwsVHC5RrSw6czynmF8W4DZnMTHtHx2vmOF3zZAQs4NMIb73CJ+
         +O7SlAvWAX5E3pd07Hnv+VHRDiXkK7hKYbXQQFbS42UMFys4SkXi4Ga/Uh0sMuMZcFfu
         YuFIC2mYdf4bvU0Ueqtwc8V9CEA04TCYsvM40d3j5/cxPiXV/hZz0nV3ASefzH2kp4kh
         OF22M2yGt3f/f7L30sFeMz8VBqXRyX5zU9Gx7FwhHRvSsg38lnbDwsAqH9LIYi2zEcvo
         Qz+A==
X-Forwarded-Encrypted: i=1; AL+hErFkzmtcVsrn0/8W0ApHS64FiZZWkEJNDAp1fIgMzBy5zw1bZcGrgEX+GzpQj0QRVX01Ss0OCrxMzRnZRAnA@vger.kernel.org
X-Gm-Message-State: AB4q+uEn8YwKdxQFRF2KdZj9XWSP+sVg0m9I/mK+iDbYOX5/Far2uy+5
	jtTQtt58QatQLwAvAUVl/m8u2jcl5ot7XbZx+aVLh6yNYvqaaR7imK3UoUGIdXAn
X-Gm-Gg: AZFdTZe77bwUrSQVL+elD1TUMNJPDAsTewFay8stjAZvPLVCH7DYS76mrJ2rUjnfZ6/
	bNeeeyYbk6rpM8elysEyEZBqNf3IWrzzf7W02wDk1Y0RhQ6ZMjTDtUMh3xdjGJJ0C8kITIpiysg
	sMuxGQ5QQHZM8vfPubt65hv2NFhN0NminmC/RNvgqUYGJYa6M6KMYptCysWcrTvhqc/XmYugYIB
	LgC2m1wsKW0EGjmHOmPLO24RWM3kF4/gB+Qo7nJTZXXSA89/6y1JneSebMUse5FOEJS5GDnGg57
	TH4X7uwP5ZGbF1QlmQ2dTnYXygak5Xz0jfqIRdu2X15tEr4oNRojH4DoX3+BcTs/J4H81AzQ7HM
	RarNMFuxIaLdA3u8r7cpkBZFGy6vf7EagbbuDAbamurM7Fy2/DcMFfdE1XD2zw6UfeoQY2dHgB/
	iAlw0tdL5xbHAfG/z4fjaIplh5yHCgCzhoxSQKIMTqQOGu86SSCdo7q9I9syeEiIXrd8Nv4pgeI
	XmSOR9fm19MHZ6bOl0HM3RCSu4+t67Spvw3w6QEDDsTtFj+8l1N8rBIxByBvHVh19quD5dd6c7m
	ucL3HnNyufsFa2Vlao2Jjs8kT+9dNszwy60Kmlw5gFNIjPUHtfu74M7LstXPAB6uvVQe5RVf+Jz
	0hona/cEmqCGmmQa6XfhgyBQBu5cwwz97GZSDFJCDYgr1n3EB4WHW6lIEgDI9+yGxdZzO2VHHMN
	+5PNnlp64S2RjvO+XrKcAT9P+I/6dwR4tIhgmRs1sC8y7ytHRnARrW3w==
X-Received: by 2002:a05:6214:248c:b0:921:d25f:bbbf with SMTP id 6a1803df08f44-9249fc7236dmr520833436d6.12.1798666934708;
        Wed, 30 Dec 2026 13:42:14 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92685826534sm82692796d6.36.2026.12.30.13.42.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 13:42:14 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <dfad45d1-32be-49da-b7b5-1148a8f59971@gmail.com>
Date: Wed, 30 Dec 2026 16:41:42 -0500
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] rpmsg: qcom_smd: Fix GPS stalls on the Fairphone 2
To: Alexandre Rapaille <arapaille@atlr-engineering.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Stephan Gerhold <stephan@gerhold.net>, linux-remoteproc@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
 <2f9e48cf-235e-42c0-b377-9f7194ccb52e@gmail.com>
 <VE1PR06MB708658D90F034935AFA0D7718522A@VE1PR06MB7086.eurprd06.prod.outlook.com>
 <15fc574c-88a6-4c92-8cb2-d0af74887d93@gmail.com>
Content-Language: en-US
In-Reply-To: <15fc574c-88a6-4c92-8cb2-d0af74887d93@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alexandre,

A follow-up on my S5 boot freeze, with longer runs. Both kernels are
still 7.3.10 with my other local changes for this phone, and neither has
my send fix.

Restarts that came back:

  only your RPM message RAM patch:         500 of 500
  that patch, your series and my bounce
  buffer patch:                            325 of 325

There were no freezes and no RPM timeouts. The second run was meant to
reach 500 too, but the battery ran low.

An earlier run with only the RPM message RAM patch stopped after 36
restarts, when the phone hung once while shutting down. It reset by
itself and there was nothing in the log. It looks different from the
boot freeze, and I don't know the cause.

So your RPM message RAM patch seems to fix my boot freeze on its own, and
I will probably not need to post my send fix. I also saw no problem with
your series on the RPM channel. Thanks for pointing me to that patch!

Best regards,
Olivier
