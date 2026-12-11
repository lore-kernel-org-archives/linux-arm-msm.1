Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004364;
	b=xByBgJAYOaV8dmZkTfaku3kDjfJUR2Ca5Yudebc38Qd/XS3DU+6WliiD5EvmZfaPutxx
	 U6QOmKDN8llZWWetOxptoZdkgl5EXKlv3GrhAyvAGA4EFQM43ocRqJIhtyvSQUkl6cr4l
	 WZxb/CxJT05xnL/0FtpajXLQrR64gqNCTzNtnXW2JKlsS9mW5Zz6/lt/mOwvoSiji3B71
	 2X1fnEvIxPgTQi2CWsZEr5FCYrl3rDA0UM8DDAwiESM+HAoIdjq9bRO403PpDFMlmCsQa
	 UvaZVe8Wrvt14wV3/2M0nAUXt9aSbtCOqGLJ0q1OfZTtuAOdjimsRL/LsYHleVrkLTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004364;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pg7nzZThboMVaCCFqpoqdLvVn9xVPLuskB8SGRA/dN0=;
	b=p4fPdsFr7FMEFGEkHkYExDS4PCX78fJ4uncoxYUZmVx+9Y1IjTADtk7nYFhbqWZxnIIo
	 Q9fi1ULrCMqolf62WpQ7r0cSzw2Jz0wgYire36f5WVO61n4U12X/8SP7NYGDOgS8OQCRy
	 aYLD/OdWZbjJb++9utdRKanpAXwDfAZbEUXUTfHnZP4FPn7vTjW8g6fp3zIcT+YD/sk5X
	 zH2aBa0b1ilMyMWtnZirXBUuXXXnHIzByjpfPtOqs2osgGr7gQvSMw0/oJd41bj0IpHA/
	 lbGyIKgu6OL5BP661Mpxd8flZTDFZfSySnRhQU3r5xXml1O55eYs3nv6hC8e9riXS1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+4kLwGQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XfRWHlFw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0AC606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D0AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+4kLwGQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XfRWHlFw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvEOo946239
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:52:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pg7nzZThboMVaCCFqpoqdLvVn9xVPLuskB8SGRA/dN0=; b=V+4kLwGQ1IAYzG6b
	rO3VRkKJShgx7yzjEjjU0iPprZtrePV0MEslZ3PgNzuvH1yWbf0VMUjPreFjMPQB
	FvERnpW5+D3Bc7Gi94Qi2sLqLVM4MzyBE1Rwb5PJo0/2Ftd0talBQWwqLpzBISGC
	d2lhBfQj/uW42MxrhWaL1YR1mweT5I2G/CEaN2TOsj2kdzAeP7AjfxTdTQKV3pfb
	s477a7rwLBHJqHHRkDe5yyseGhhFsoYBCOvAXeg2rd8+jHcC4WSmusF0+OZ0JOrz
	PRx5AJhYtsGKk9hBZ3l9HCRvBBnFU9ThJugW6G5LBgIcuGSbMb1s0LdU5aovVHLD
	uzJgsA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8j3ab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:52:42 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so65038e0c.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797004361; x=1797609161; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pg7nzZThboMVaCCFqpoqdLvVn9xVPLuskB8SGRA/dN0=;
        b=XfRWHlFwcjROhqDDmTXtbwfr9riMDtrBXSAPxWnBsPuu4huw8ydaygIWmWSuW379kQ
         +w6t8/OyTjRqjsGM2rkqAGTEGw9KvrEon45YKloO0ayLlAFCnkse4j4k0FNNWp3Z8Q4m
         ScB+yYF0/f28KkeOW2PFoLYm0Cs7ryHiLOUCaoueIy2oZWBAThKanwTBbP6pUEUlL7f3
         pG4cLitXTMovsi5u5iFgICGnjTNuRjVb8PlOGz/idPBgTVAAnbUASJNqoBV2hJF+vQGr
         CkB//snnFzUp3CGsooVdGbVOjVXhRmCXZ4POYH9SMA2NWiBsMD8t57/Uusp00KpISrni
         X42A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004361; x=1797609161;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pg7nzZThboMVaCCFqpoqdLvVn9xVPLuskB8SGRA/dN0=;
        b=u085O2R2TRqsylCtHEKXiDgrE+hVF35VUtHWpfO6xeLBNzDtXZHneQUVcHFbruUK81
         KFA2UlJrCNKr0Hgmfla+RYC6lIV0rM0r+leYhelNCOkv9ZmTW3om3gIdCAC+gex2tCrg
         FFQNi1+ZOmfxT9XTBw4NJ67pdd4Cyz8v39NI8I3OcmQ17JHyO7qkjZ+zVYO2EklHyV/7
         HmBjg0zvN6uhiHV4wiOKnaAQwr4fDrM08mXbCSx85of8fTfjo7V2sJLHaGt4xVwHCNM1
         shFycYyHC7+3f/PrzJIm8qaa4sJcgEZvP1asbwLGH6nx12czQVYj63WTPZsNOuopvacH
         3k+w==
X-Forwarded-Encrypted: i=1; AL+hErHWPH4mvBQMgVrJN4h68n1/c2Aq61u0lnx1VJd0nPtrfhFLT1u9vO2EofI2abETVyB0Epg9Wk5N+VEknczW@vger.kernel.org
X-Gm-Message-State: AB4q+uEE+pnLtOoN4Licw+nGE2uJFhVj0QwhrPd7DreuSKrgYX4T+QIU
	AN6NTvQZ4kEWfZFLitAaHhRdyocjAzhspNRSsv7M8x1UUsKrtXd1pKRUwFtFTaGPVTTFjxslgfa
	61FkzRjkgUCGh2M47UpMdtYWm3Pnbq8esEEvPkMTwTEOOlMIhIEVmk9h24PYvDFbZmdo1
X-Gm-Gg: AZFdTZeydhkBpKPexrMmRc1Z601dM8tWZpsIqYwqqrnidi7kO4Kx8ALupoHsPzsM5r6
	UCBiKe0AETfOqOA0wGys4jqzlvA9Hkl3Gy/IPktRne99yY+R3hlcrPvCZmJjw9xCZ9f3ryDjTjb
	VbrGlppsS4u6f9NeKMRlHPjCZR6NWRiJKbORzG5UXZTsSmBUVpSi55OQyMIOVyUwmwraXnKHd0v
	7mbMg8LHtJY+qsZx2MrrJ3E1pEcx4VLZUfmaQw9NHFnKZwHp59PeTG7DOQvPU9Hv1iv7f4AWcwb
	NTYTy9xQ+I12GIjI/Z9VZQpFb952JxqMh1NpK9CouWY6JX11j3OS9bykOLKH08MeeFk7r1hWwBS
	EyPI8q96my5lycYM0+uYcL6MCfYI/57GJcEQZIcc9VQue36F3n/AosQD8vJiDq6pHT0HP2RU=
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f06c0b0380mr1080695e0c.4.1797004361512;
        Fri, 11 Dec 2026 07:52:41 -0800 (PST)
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f06c0b0380mr1080670e0c.4.1797004360965;
        Fri, 11 Dec 2026 07:52:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa9a06sm94267266b.50.2026.12.11.07.52.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:52:40 -0800 (PST)
Message-ID: <cb307493-e82c-49b2-b351-31cb4fa23734@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:52:36 +0100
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
Subject: Re: [PATCH v2 1/5] usb: typec: ucsi: glink: Handle a restart of the
 remote before the work runs
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Sebastian Reichel <sre@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Joonhoe Kim <26rote@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129134442.579-1-tvlad744@gmail.com>
 <20261129134442.579-2-tvlad744@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129134442.579-2-tvlad744@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfXxoiNmD+r/xgh
 yTeCJSCmXYXXE3d0kycLyu/7s4XyW3yBUB29lfDNEakC59JhplQDzNKiqsD+vicpz6SkslzSWMl
 GusmziDVNbiohOPM1W/yUtqdIlNIxwZYJ4pyoSscXs+Rh0OVh9Hohax/cHzO3Ex+DEjHXxJ0uWp
 YNzdIxdLkipyUub9uZ8WP4hdwBz8nXkn/hO5I+XBBIMa9gns3TQNY2iSm3pbxr/3Hwwe8H4PZq0
 iDlpS3xnMYPdmHrpssQme85kMRp2f5BJYSRHTRvEBKk6cBOAAW1gWWnnCx9zu/a3GDB/FsP30qZ
 IrqtNd4XGi9l8UuQ4CrOj/rhHglgAlBOOx9aMlWNPPkSXdsAdsaIQe+EpgGXGvThzm1AjMlr11k
 N77fXJ/2XZPFaPCkhm8l9pVOD8jzb6wiyBHRtZuITMlqk2QIIU/3wcQ865q5grGATMvFwvs/jk5
 +kMy8KNE5WS/hHOxAeA==
X-Proofpoint-ORIG-GUID: HakDsnaSvSXkonNRIGdJTl9tpt87v4NF
X-Proofpoint-GUID: HakDsnaSvSXkonNRIGdJTl9tpt87v4NF
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c1c4a cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=8g8cvIIJr64e1QiM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=PPf8kqn2ulLSSKh5dDIA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfXx97XetfmO3JB
 6i+vdiK28obrcsISG6Hh4tMe3c8tCpiu2YKOJi5dOimSQ9TNbnQ6Ai0627sUzdGyCL251Y492AC
 XETvFn76HW6n4PDZ6WgxyB9rRU357U4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110063

On 11/29/26 2:44 PM, Vladyslav Tymoshchuk wrote:
> When the remote service goes down and comes back up before the register
> work runs, the work finds the service running and UCSI registered, and
> does nothing. The restarted firmware is then never initialized, and no
> longer reports connector changes.
> 
> Remember that the service went down, and register UCSI anew.
> 
> Fixes: 62b5412b1f4a ("usb: typec: ucsi: add PMIC Glink UCSI driver")
> Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
