Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564767;
	b=uTmOyZUWa+81Zzu9JmUmAsjEh3OHhh+GkFjgYBdddeOnda+2S4jvvLJ7/ptjrly+zXvr
	 tt9E3zILqugThjCPlOO7kANdBQPZVpEQPw01zVLXK2lTZz5lNQfIVU4SaQ9vNcdg4YaO4
	 8P3r0HaG7tBTUXufYhTobeoiYjBbktkhJBaV+TZLQ8udAydaLkIhsNJ3v6f1yC/EsEc1j
	 jzGGwfG3I+MMweZPxF4DWDwghIVtAKNlyJuUpgIgY/X9w2nrFqEMeRX78XPBTPSlLG4re
	 A6cOObsB94PmiSYEx3uxOWKmYT+fShUd+y8ecL0Er7KYvAVTwl+fvpHHMrpQEiWzG4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564767;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eBrRRHNWgO0MWTWDeyJh1+LXbBUhiyAwBrmn6BTc0iQ=;
	b=etRB3QrGBBE5LzbsNKRT+wuQwWGzrGAiVkE3wynvOOM6wYUEs0sOG3mvnmOPOQiqhmAS
	 Up0Vv5yJ3wuRebiSfvAU8wFumrgwYqVTXLmoCQ7BgpTfXrdLHFddLRkYggfVWgvATaxjU
	 oYHdURI4h8hYnCzDzXKM0UJgTJEDqnDjVQBkz0zzFEmdBzgYx5W6F3L4WDmPz01E0alqH
	 WW9Vx95HLyL93rBDdNkVKQWioPLRPhim/lGmMMYSWgx6LMjVBJDu04dqKy8yQ9ksAukWw
	 Yi096cbSuveOZQrew4cZPegK8h0X6fROORYQ+dSbD4KH2DgemxKBYbbjPWm3GykoQUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BW181LIe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Heoy227s;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D2D606A32C
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D2D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BW181LIe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Heoy227s
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu6Vj2729622
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:32:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eBrRRHNWgO0MWTWDeyJh1+LX
	bBUhiyAwBrmn6BTc0iQ=; b=BW181LIeOs/Va9NAT/qdgdjJrESZD7Skk6X4Wx+o
	4imPA8K16BXO4c/A16mdyBv69+/XA/Z3dnZ4DGbNILe+WozV6pIli9tcH+NNTbDA
	MWODkyDpNuBHGPea9N02TXviktcrqM1M4zS4qu5uKpQFMmJhxtB9puZC1hNAc4oj
	2YEAzB0aW7EjRXi575hYFsEUjcgIQX/T10LZXWtLg5D5ywXpZfKg8KRmt8s6E1Ow
	Vc/ccwA/in/VM90Ai0hi6XrS78o73hzXvzDS+PaeHuqq6rUpzBQfEaIGDUV6BxTV
	10Jw0YCrlzdVD2u+gxzADUxPOuBnhXkvGbJ2+3VX2ChC3g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90tq2g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:32:46 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a7d1cfb4eso190622eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797564766; x=1798169566; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eBrRRHNWgO0MWTWDeyJh1+LXbBUhiyAwBrmn6BTc0iQ=;
        b=Heoy227sbfLcd9zrK8PKHFn9O7DWMafj1rmJUT7KzZ1SFPYspQeyeAZ/ENnbt8IFKV
         t/O+AkJ0UAq0Arh+H3/qyFseGefWyTC6DItkW2uqM8H6RYBkiMGZCsuIqvtsN2ASX/1V
         Rcf8ulQrmev/3UHoVZQdERW5c86XZHYN+Ho0DlKpq70PVb9tij7e62408HSoqzncb5Iz
         XcwLLccZCSmQ8ykQfXytySEONBbrStr2pgBjrYAd7WLfd9Rvz5CtX/NBR+wStfkizTZ0
         RMSpJxXouo1ZedKUm9kmBjcUpPAguCzewgWZkGuuoOamyRQJ+kKsASklfsVKfOO7CzvQ
         /rsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564766; x=1798169566;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eBrRRHNWgO0MWTWDeyJh1+LXbBUhiyAwBrmn6BTc0iQ=;
        b=FV6oMQsiv1tR8IAge1JF3WjJXcXN5y/GzPOJ7BtCTZzvOSJ/hjiHeppUHAlChrQAEE
         kChdYreZjmB3kF1kG8KZ2V4aLNbDsM5BRQeuf/i/2E80RAOMff6+t+7JrrklbGK/r7PX
         wgh/ueh1q2lJFVLM8mY0rE1LlsUW+r8h6i13G2S/Fio0li/QQIzHNo43f/0le+TG48CX
         y/tnO0KFUsHgaV0La2MXK1fpn3hg9dKtr274iWwrFCaXclcYlUz3moqLZeP3Ejuof90a
         eA+jLI33r9SoLu2aHNJgvedJ/20Iaei6xIF9V00aBUsHWNTmxQc4k3/gkJD+sCiy9adV
         HLeQ==
X-Forwarded-Encrypted: i=1; AL+hErH4YVOlHLj6BUyfl+C9T5pFO9re/aVJcSMjc0CzWR1jldhzsO75RQscl5MijLkAmfYrm82gpDx1rZVKhBUU@vger.kernel.org
X-Gm-Message-State: AB4q+uGw9wWw9Q3cLP8M8lVvpfdReWw3yOJmJ4zQQC9DCy4hUh8w/EBI
	rtvvd6OWX2Pk+YGPXOvePcENUf7mkGfQM6mg78sA9/xmWNO8zbL3elKrsoq3jkwjaC8vSqbSTI/
	tOmAkRnNo8Rp/H6NfiJAojDDa8kDVjsr0lMtluTaFCxzEJOFmoToh4JGARTwQIgSAQl7F
X-Gm-Gg: AZFdTZeYnLS9/TzQ2Lpo9S8R2LUaTmiFRGHJziLeSS5P6mBV/K85khi2O++qbd3o/fx
	xgFvSmgZHCiruij6ydRVuULjei69qzpwasyxVAH1zeiY2KBmziC53HQyx+k7gcHnIehu8ewE5o+
	gc1TuOJor9drYZjEbo0upy6nmfhbKeT4Cu+9DSnwGtbQT2DxDWIXgTGe+X4b+sMAfMGQw/bmkBF
	HmbsxH6mjSzx3FLmDrd2jw5ysp40OHFpxgFQIERrl1vFXUe77cH1r0PYyIiJHj2O4XNhtPwJ0BA
	kB0f2CuWTOamIXmJoH2ViVtZPuks/YTFD90+r9mH3L9Cu4fV0BVt9L3DkmDwEdWILjFV2JFc35V
	RncKDg5vq6/wNtuH9fIHgPTxP+jJCP6pc+Yy80FwjaRETPdaRYe+lc1ZytuivlFrrjtAVSIVJTw
	pxdUwLek5mY0kFVLjg1fqH4d04Xw==
X-Received: by 2002:a05:7300:501:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38a7267d048mr6330261eec.15.1797564765638;
        Thu, 17 Dec 2026 19:32:45 -0800 (PST)
X-Received: by 2002:a05:7300:501:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38a7267d048mr6330239eec.15.1797564765082;
        Thu, 17 Dec 2026 19:32:45 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm23817463eec.0.2026.12.17.19.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:32:44 -0800 (PST)
Date: Fri, 18 Dec 2026 11:32:38 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: describe the PDP SCMI shmem as
 mmio-sram
Message-ID: <aySpVuBnxz2I5wl9@QCOM-aGQu4IUr3Y>
References: <20261216-nord-pdp-sram-v1-1-226a9bf15e1a@oss.qualcomm.com>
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
In-Reply-To: <20261216-nord-pdp-sram-v1-1-226a9bf15e1a@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 5V1avuhUKni-iRiq7Cn9mc7gtNlyjnhr
X-Proofpoint-GUID: 5V1avuhUKni-iRiq7Cn9mc7gtNlyjnhr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMyBTYWx0ZWRfX009+hvONP24Y
 1Ev1o+2UH4Dq3A4WuBpdNh/uKRp7EWBgiG8KFgHQorNE6mRY1SUvYIA1yM1lsx5kYvIbJhE8lc8
 1Kp+EXyPbKOmreK7bXeUV0s2FQqVAqV0+uEYexgV320OsUIgCMLCyfAWl4l1Y8jAmnATZgoa2K2
 rBaEdx8zU8SA4hxJSnVnqG9a6JheZd99nT3RHPJXrLfe16RBlimSAuevhFnCZWcl4+k1YoH7OX7
 3bh+2f2p3TaworGhs7R71gd6K0rxafLI61gvn2sqbn0/AbzqzhPPG9iyQC5zsuMDr17BSI/YtI+
 mffCqujNVi+QddhkJQH77P4hTcMnsBKFlCk1P4jgiKYy5dDyuJWY7R1rYdExFNO2E+5JMOacfAN
 IpFetWbYoCTMChrgIdVqpN1oVXpxQVnDoEMgHlaYZmQhlzpaWEHWRizpv6GjI2b2C7xDSnFfYfv
 ZzdN4fbHqjDmDo3czuQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMyBTYWx0ZWRfX3h0VhHMGtk1V
 tSw0DmLJL/tW6HS55vY6UQM+nB1m98OulCFHj48HkJCwu8LYTgghZ37162frXf6tH6wqx0lzNol
 fAxfFkyxm+Cx6fkVPYlD88E7yjRVH9A=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24a95e cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ievdf0Z0iK25GbeSf9AA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180013

On Wed, Dec 16, 2026 at 03:04:36PM +0100, Bartosz Golaszewski wrote:
> The kernel only reserves the range from the first entry of the reg
> property in a reserved memory node, so the second part of the PDP region
> ends up as System RAM.
> 
> The 0x80 byte shmem nodes also leave sub-page holes in the 0x87608000
> page that memblock still considers free while the linear map rounds them
> away.
> 
> Reserve the whole PDP region as a single no-map node and describe the
> SCMI shared memory channels as sections of an mmio-sram node.
> 
> Reported-by: sashiko-bot@kernel.org
> Closes: https://lore.kernel.org/all/sashiko-outbox-268742@kernel.org/
> Fixes: 5e97460df08d ("arm64: dts: qcom: Add device tree for Nord SoC series")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Verified that cpufreq still works with the change on RRD, so:

Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
