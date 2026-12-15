Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341948;
	b=y7zgwIuHdTmFMvuuetzGw+OPeZGnkVutzbzKOD8NW615feR70pCx86BMrkxb+o4qYH0v
	 Or/Q8IUPpZ/rNA8mufRbKp1Os+i6q5IZtjO52uUWIF9iR5BNODELYY9QG0imT8ah8XnMd
	 DOiwoR+OowSsuXFtcvo8CFHUFI8oh3xD/3XPNMFyO1eYTR0UIHmzUSsBRlHNp6/U3EVpX
	 DQgcYEDXOJoAQlaZV3Qekex2Uz6rx+65JKXr3nJYwGtq0hmVwMNn//s/dtR2vFvnot60D
	 KTYbcGuZz1HYKzZzN3dT1b7qxSbAoTrQT2knwshjoY7QPED+CMeq6EL8+A+z2L4erpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JUw3A7E5/ooWbe44qOG5kV7UW8NCUBb+lIbOEDanZFE=;
	b=GtweWZcwc2DpGkEBRKB/8hziqRhSqL9jUlyTlB8k7XN3PpYJaaT43bRhQ3BrfZ2ndGpH
	 vz8hFp/IWM6Jl/RNBeWTOG5eTE0B/5vpGSgCbfTwULLnubOclky4ui/7yLYGRdKm/nFlK
	 HobdMosD68HH+t+ADIuBwFHk1vFMliCxEvSbc1O8iR4Uug+syf/L8fd1y2JxM2dmXKRfr
	 vxYo/14co1HGVEP5XiDDZMNkm04cDxjEooH6DtpgalGY0VoDqbp9NNtJiNV4CbdVcq7uT
	 rHLXJf5bwGcukEEyk0+cQ4KSab2LMvVWwbez5sE0tJPkQ+FqX/So6j+wz3inpar85gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VNOikNI1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hKRoYcmw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210EF606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 210EF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VNOikNI1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hKRoYcmw
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD183d1238283
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:39:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=JUw3A7E5/ooWbe44qOG5kV7U
	W8NCUBb+lIbOEDanZFE=; b=VNOikNI1qT0kZ4vOvHc0f/naskRggcu0tYkIA8GQ
	bFEgiFi69DrDjd6aoidChN6jq5QWrP6Gd6C8NnB14x24g4hnAD8I9QOZwH8X9I8A
	s/ePYJAQJIRrZpupdbkaxWidQRTqqq1BGACGE0Nh9b8mZgBUCTZRrP/GfHq+VACg
	MTyW2mFnMYHecPCtfXsY7Eq+rHBDrWfen+oUVDl6tP1XOh0BgPlfnRYPWMC9xj7A
	uJQdB25+wEA+HKrlS6+53au/WXvXoCudf3T2pl5ImyBsgwwK+xDJ1gjcVrmcwylq
	3OQQgeRa5JhjwwqwKIBW4Cl8MS7sUbJrMYTMzxWsyOGKyw==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mj5t2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:39:06 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-86c3a053d9bso13959957b3.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341946; x=1797946746; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JUw3A7E5/ooWbe44qOG5kV7UW8NCUBb+lIbOEDanZFE=;
        b=hKRoYcmw3qNn3+C/9gWh4247T6vl8c38ZQXKDYCj6leoSS4rOSVKbxCgDTER5y3ETF
         Q5ekx0x2lj7ic4+Sx+11DusTDSuOm/WVYKc+cHSD3zQWq9S+7g7epEA1hJUCPRB1I1HC
         aPrkeUnwV3YiIfgzCiKR8hum4F4OzriO19zLORULJhPRbPZDY/AJaJL/e5xNDTPAMk+m
         X/hchws1xwrDSfWOAtyDn4vBsUGwGHYCTirszlrr7lwF6/Rca6KliiABeAyJiNsJs7xj
         DnerYfO32cwBZgq4SHt8hIvkRfw6ZcLEtQ3LNgR015IqfWnXqHzuRoGzN1q9fCdnA9sU
         qBuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341946; x=1797946746;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JUw3A7E5/ooWbe44qOG5kV7UW8NCUBb+lIbOEDanZFE=;
        b=d0MJvKxJAJyv3X6Go7Gfx7nOzk34RYL4x4Gl/NiFFcn1nsVZ92+VjW8BEHm0Sa07hn
         ogaUGftUXoUAQo9tlcbRyXufLLI97n0tvpf28qctuwPEBW/pl9gUoTOw2O9ZKujtLZeA
         XUW+IjaCmROCZJ2m+Wwpfs52gHLkwpV4nvm/ebWy/XlxhrEwUBaIGr2RpKzisVDT4TtK
         J0JGW+w11Z2n6a2aqLJqiYDcXcNVe1n6yWbq7R26Uo7BW2bNS1NsglqG6nGZOko9VYH5
         UX6N3w9InZIi0ea610UlUfZ9nlRTLIqjDArrMQs2epS1ESY9ZVdmQgifTnjKgjXUYDo8
         llkg==
X-Forwarded-Encrypted: i=1; AL+hErF4YRjpZ6K2C6nbFaXOJLifpo0I5lLxeKMgpiKlWLU3zm+5Tzp5M6jUm+bImG4/h0Yrwei9hLRDEkgI8KAH@vger.kernel.org
X-Gm-Message-State: AB4q+uGqGYd0xBSEsGzW8vVDIoWY2Tf+FqcG9cHGk1Imw9bcT/kC1aA3
	BoWczJXFwR1OX+7EA786DcaarKABGft8om+/+jjbYk8ffJSZiH0H/ld0lHkLSu44ZIX9E+EhER4
	qZ6vLCvUpoNVOxbdgTgtKzebadOk/NSrRSNOyHm985BMypAP62RrHgcWLVoULhucw4sgL
X-Gm-Gg: AZFdTZeCdrahlCuMw/XqCRnOpPuFKW0W1/LcgcCcYhUXRiuTp81NM1dRedIPGTVHCi/
	242d28HyxfDmdly0ROyswHD1cVYjVSc8XW5rLtmlMpIoQ416DQPryO6YL0PEchMzRC6IgSj8UhA
	k+tsfPzQlG0gnx4ncNwrO/hejACpIdSOLowbfwuS7k8Fauano6xDVDcmgWJaKuesmhn0QnMWktk
	vXdYJzDwNmAQdiGSJk+VOSMkUmpF81VbHob+MJT2aIvOMOahbfig05d+0ldFCXYttXSWOXB2A24
	OitUO86LqgrQtxtuCV/V2/5Hh6rQtcGbHBOn7pAIt43HwETn8jA7JdBHaSSpot2cCrrX4drl1Hs
	jYugOym6847ozNEHikJlR/4BsbI1NZbULbke+X8lGub5QcwXQNxioZClPf1ycuji1vOoBdQpNwT
	Fey4RioMHh2cwhwOAAIYPLy/DXZQ==
X-Received: by 2002:a05:690c:60c6:b0:8b1:60a1:cd3c with SMTP id 00721157ae682-8b7a54f707cmr10890137b3.41.1797341946358;
        Tue, 15 Dec 2026 05:39:06 -0800 (PST)
X-Received: by 2002:a05:690c:60c6:b0:8b1:60a1:cd3c with SMTP id 00721157ae682-8b7a54f707cmr10890007b3.41.1797341945860;
        Tue, 15 Dec 2026 05:39:05 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433823sm8766917b3.14.2026.12.15.05.39.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:39:05 -0800 (PST)
Date: Tue, 15 Dec 2026 21:38:58 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Restore LPASS SoundWire audio after an ADSP restart
Message-ID: <ayFC8nyr4ce5oNKh@QCOM-aGQu4IUr3Y>
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: ujLsKx2I56fUFXBhBAQnGTWIrGPGTjg6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfXxKmRlYrdUcdf
 GODlGjUuJ9aUWhrBszTMmvynJdhnYrE+PKJ5wdpfUM+wm950PcbJnpoGgjQRXzK/VJRys0j+cGU
 YVq5TWFhqB59erlAmD26fXtJ2nwwgg05iL77lMD3qYsm3jhX3n7URgFaaho+wc7o74eMvi1m4x1
 SPqovxn0sjuAvnO8AMj+DkVloehX31Ut5XSuDExWjKiUFvLIVTDwTWWo3GxY4bvIyey2HVKds89
 ZGIsvSzi1uvJ1zfQt0BJMeeA6Jjagt1mXJnVKPj8J2EdXBp+Qs1bK62rlWjQSR0Oy/3S/56Lb6S
 jZoTSK37NKTkq/bQO/DB4IDiRimUHPWddOPtwcSg9EoCvYSMU2kWYzU+6G4XxfAbZfc9fyiakVK
 mPp5Byqgsg9xDIXLFfQHI3jF4BRMpkig/OXHlLFwiudhJL62f0NPrUcShzuo409wytaVsn48PAZ
 fErkIvtVIVeHdExH0JA==
X-Proofpoint-ORIG-GUID: ujLsKx2I56fUFXBhBAQnGTWIrGPGTjg6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX96Tvyth0Ugwo
 A4EpMlDJ2CgZhfvnCdQZ5Qa8NWo+tEBIdDUcaqI3sjNz1eRcQX/FQLv2/1o1pifP+hFueKavThM
 HrNUY7iM2QgDc2Apo90HbEhEs6nNEnc=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2142fa cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=uDwUz4wk1uoKJumUBCYA:9
 a=CjuIK1q_8ugA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150054

On Mon, Dec 14, 2026 at 09:17:19PM +0800, Shawn Guo wrote:
> On the Lenovo Yoga Slim 7x (X1E80100), the speakers stay silent after
> an ADSP restart (echo stop/start > /sys/class/remoteproc/remoteproc0/state),
> even with the sound card back.
> 
> When the ADSP restarts while audio is idle, the LPASS is power
> collapsed, and two blocks that the speaker path depends on lose their
> register contents without anything programming them again:
> 
>  - The LPASS LPI pin controller. Every pin returns to its reset state,
>    which disconnects the clock and data pins of both speaker SoundWire
>    buses and drives the SD_N lines of the four WSA884x amplifiers low.
> 
>  - The SoundWire controllers. On resume they only exit clock stop,
>    which can't bring up a controller that was reset, so the link never
>    comes up and playback fails with -ENODATA.
> 
> Patch 1 makes the LPI pin controller keep a copy of the pin registers
> and write them back on runtime resume if they were lost.
> 
> Patch 2 makes the SoundWire controller detect on resume that it lost
> its state, and reset and enumerate the bus again in that case.
> 
> The two patches are independent and apply to next-20261211. For ADSP
> to stop/start fine and audio to come back at all after an ADSP restart,
> they also need:
> 
> - [PATCH v2 0/2]  misc: fastrpc: Fix dma-buf use-after-free across channel removal
>   https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qualcomm.com/
> 
> - [PATCH 0/2] soc: qcom: apr: Fix GPR probe callback race and teardown UAF
>   https://lore.kernel.org/all/20261213-apr-gpr-callback-races-v1-0-64cd546c3a65@gmail.com/
> 
> - [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
>   https://lore.kernel.org/r/20261130075333.43354-1-shengchao.guo@oss.qualcomm.com
> 
> Tested on the Yoga Slim 7x by stopping and starting the ADSP while
> audio was idle: the pins and both SoundWire controllers are restored,
> all four amplifiers attach again and the speakers play.
> 
> Known limitation: if the ADSP restarts while the audio path is still
> runtime active, i.e. during playback or within a few seconds after it,
> the LPASS is not power collapsed, the registers survive and nothing is
> restored, but the link doesn't come back either. A later idle restart
> recovers it. Handling that case needs a notification of the DSP
> restart, which this series doesn't add.
> 
> Shawn Guo (2):
>   pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power
>     collapse
>   soundwire: qcom: Reinitialize the controller after it lost its state

I hadn't seen Ajay's series [1] when I sent this one. It went to the
list a few hours earlier and fixes the same SoundWire problem as patch
2 here.

I have since tested his series on the Yoga Slim 7x together with patch 1
of this series, and the speakers come back after an ADSP restart. So
please disregard patch 2, I'll follow up on [1] instead.

Patch 1 is independent of either SoundWire fix and still needed.

Shawn

[1] https://lore.kernel.org/r/20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com
