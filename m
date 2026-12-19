Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675603;
	b=zsBLZ6j/EsaU21Yyk8E7zOs/8r1BaXrQdRQVpmZH+SEpMpesjXaAlzE2Q7z/DvDRaGId
	 mvOf+u42nA6JDzzNh6dh1FrHK66MacIof4SMuwtNvpp4wiXj/BE6GVcE5k3Lv8BN1r+5y
	 SoW8osft9AsAkHdtfWwCujUgqcZFHXLj4n9elvb92lQFAMJwwatsrBhFZuopa1GOWrE1l
	 rnVjupzkBBuAVztIoGXPp4rAszRszxwMHVAQqjUpeqE/C/klSh2tqRrCoZNvQTyVY/swP
	 r75KrWP77C3Qe66xF8PxGqLwTVs3cOSvrn3y/y2LCf1FVoKO19MS+Ol66L3EloVkHsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EwLE3ND0vDf7EZNSFkjQmfcR7I7kbzPAGOmYWNDeC6M=;
	b=fvE1QXNiMTTf2cBE4PQNeCMTDljQyyNpxp84k9P2vgEfH/XZDJDqwzSoVYOCXPLjn5Tq
	 X5v6OVk4SUOxghmEXbYEVjgSwK+a1ArODpWCAk6w3+hHcKc2jMAmb9UiUshnJUoFYH7Sm
	 0IV7oT55X62eZyyJbhiX724AA2srI0aKAy00+i8Nvclwhtnztc1LNM7v0VfQCWUtmHSec
	 Q51vSAIODn1+b9VjwLTqx23UCCgsQoDRYvHprLKmMlCMR1IF3lcAcw+yZFGtH2cN/758S
	 UXcUGrHmdzmDYAuEZu7UFy80Kz13cvk082+c/M1mf4gGIcu5VllpQcimgnkOQWiJVtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eJ0VYTsh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DARVIsog;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA26606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 10:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA26606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eJ0VYTsh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DARVIsog
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6ts2G771814
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 10:20:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EwLE3ND0vDf7EZNSFkjQmfcR7I7kbzPAGOmYWNDeC6M=; b=eJ0VYTshZAmLa/dB
	jiu8K76JabQRgnu9HSPGLzDyoJngNxjRUJJbZSHugAEf0GeEMHrUiOGVO5BXaL73
	7AGcorB5vEd9lfVxqXuMyRmpku+h6R5QwoDX9g9Vv08fKAnlhvCCRffjdP3VKcDX
	LnpF6UneJMU2iTUQTkfZnuzWJwMbRa/JDAqE2m2gzc5Y2QOVC9CDDLHz3a7KqpV2
	efLdZ7HriUfhWkMUmbGMkrBzndgfaNqoALxN4gEYSh0xTre30zsHfnb/fHBLOyfZ
	LlpqCtCASoOsExrGIHi9LVSjiuE1QdRLIIysVGeKHYFcVDK+6a8XadhCUJT0MNmW
	2W3TDw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes2e7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 10:20:01 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9524467e85bso5497185a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797675600; x=1798280400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EwLE3ND0vDf7EZNSFkjQmfcR7I7kbzPAGOmYWNDeC6M=;
        b=DARVIsog2yzh2BOicEg+IaY/YkJ7cQO7vjXStirLhtnSxOZTsTmO1eZm9Be1IaH5+m
         mmLOY2A/qx4OkRAkqrhVmzRR3B34GeO8uEal095FPkxGn+t0Ndpn/2QvipNEFwY8v1BY
         Z+0n48CyKJJrL9qUh6hNnk3TMPc4f5yxACDYdJeaXbd6VCDqO/eg/rZQLgb36LtwzyWx
         xuM3NvoW1ChtkwsNHda53X8aEw8ou211btuANw9OETzx8mqfpXkLFq+BgSPjizfzE9t3
         a6wGfX6SF9aqry4xErDqB36zBkPRVHBrmJivMiWJ7iOGcOiL2hJbtU17xgGbcLzD59pj
         ywxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675600; x=1798280400;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EwLE3ND0vDf7EZNSFkjQmfcR7I7kbzPAGOmYWNDeC6M=;
        b=zsI+Qb7k4PH0fepwM5dJjrpjabux3DxzBANDkhZAZkgmlVx9SxcOrxJnGkOHywQxDT
         Xf56ximCCMbm86oJv+6LajTUZXTehvHneiaRNacjERnt8X5dRPWM+qR+kDDzrOq/XPpi
         d27okPDBjFRKTs9L53t5oY2C9ZNeyvisNJbIYbjbjB8l5WvalKz6UTfY6XHZqKdpOYve
         3QHoI88wLRXwC/WSt+o9obO9saSa8NONQz/SlkmdT5Dwc1Mmc4RMQ8Hq44TmHSz4Ximz
         hIk6BYNfy6q0VQ6SrSgUFnmIFX06NLz299ZFet1zKvaginQRf364VCOhhejn6p4maS3V
         yRkw==
X-Forwarded-Encrypted: i=1; AL+hErGP2c/tOmRm/pY2Z7RNmNH+K8kxlMBjRMu+zQV/p4CawjsaeoeRPbgdHGqh3WPLlyLjSDgz2MU7sOASTN1q@vger.kernel.org
X-Gm-Message-State: AB4q+uFBtM5wYHrSTV/scNpi0GHwTMeAgdS+jk7qnxRDfowioemwNRuH
	1Fs65Sj688XRmXn/ClWGMylZc9PVzxbLV3YGPo8oodPLczJjvPsfGYh+TNHsAunyhx7FU4xvt0s
	/rTZwrObj03KE/X2iMSgmTt71/04ynD8lpmEkgJqg1AU3CyuGwr2VLFmW01j4iWaXrDeM/PDtUU
	EP
X-Gm-Gg: AZFdTZfohSMAIlCKqoiz82VpqlOsVFlubvm5pQEtgUhIia9O9VhHBjOO1+QhgyNMOwL
	ra+uFNdL4FOFwWwNl2X9X03u6cVHcBWu2Ci9BS4BYKV5TCXYB9lXMqzYe5LCv2Gpq+zxpY4Mb1n
	rKVF3+9OQStpTY4l6vjfFHXjacdri8doMTqUQHMId3owF17QRZ5wymxEAL9k4nAmLA28RAGO/Rh
	jmeq0IBO3TTtW53VtbhCNh7AbF8Eb4EcmImaGLs3MkkNF6zoWhjITwuUDMEWNv3YJvBhlSaxvxU
	7iS7hYLIKPrJ/doqlVmTS0Cu8MIQYiHIx4TNs8nGtUPEpGEB5gmAwcWnwolxdapdftbq9bD2bnt
	M6jqk2/YrxbdPZWelk5YFWGqXsz9sEmlhhrx+2W3rf8y57f+ZHQmTFmKC1yp4s6YixMkouUNKgr
	L0P8EhNA==
X-Received: by 2002:ac8:6391:0:b0:560:48fb:6f4 with SMTP id d75a77b69052e-5606a64d51bmr23718101cf.3.1797675600237;
        Sat, 19 Dec 2026 02:20:00 -0800 (PST)
X-Received: by 2002:ac8:6391:0:b0:560:48fb:6f4 with SMTP id d75a77b69052e-5606a64d51bmr23717851cf.3.1797675599766;
        Sat, 19 Dec 2026 02:19:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm30310166b.44.2026.12.19.02.19.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 02:19:58 -0800 (PST)
Message-ID: <30202df9-7a00-4ae0-bc1f-08a4907d24c4@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 11:19:54 +0100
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
Subject: Re: [PATCH] pinctrl: qcom: hawi: add the I2C strong pull-up bit
To: Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219011332.67049-1-tyler.baker@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219011332.67049-1-tyler.baker@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: MnZ9ExjZPGYHaw6P-_nF42trAZrj21-G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0MCBTYWx0ZWRfXyskIPb6KwIzu
 hbNnRVVYqeL3FnQtAFhrySl5iFCJJ2RABUdUVOmwn3PH1eQ29p3xwY1GXXNv3a6am6rpDMCuIj4
 2lbQPrr1L9Xetmnqw/lBkSuKnMMiez21hY1+HYHaM9nNhWslS69C1BK6/ceoBXHkw3v+WXHR3TI
 8SdihxjQ9Ftr7ezM1A+tlUrzUHFBzxw0WhmCpj6jQb9b50gQpptBaQgRTSHXTmRfu3sa+cJcDRR
 CRLZ/5E3f6NYkMCthYfFSP8HIG3eKNV+FyzNM/nwqRF4siyAtEwMDwWEKkFi7Dgqyrk20igKhY0
 gzwdAl8zc1t0bzZqNSuNHCh/n3lMh6IBkPkAMUG5uAd4NqJj8KynARZ/wKPq0qi5OYNK0YvHUeR
 AyyZNWWvgSz4o2J9Vqdl6RQf65c8F12lGc4W/DMX8BRXxbz7Fz/TjMk8T0AnYmMbbjy1IMU0FdP
 CWLU5NWVc5A6zhXv16A==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b265a51 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=oY3gIKAgedOVLBA5agQA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: MnZ9ExjZPGYHaw6P-_nF42trAZrj21-G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0MCBTYWx0ZWRfX+jcuFOnUcffO
 MfXobJExuKbUbYrKOjOg/NA1BkWf9TcVH93WHiWx3PbABOo/7RfnJoR48UMksydMRrFpabrxYJ/
 TOqFs4kML4OkCJCgWka8BOebGvqSj5c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190040

On 12/19/26 2:13 AM, Tyler Baker wrote:
> The Hawi TLMM has the I2C strong pull-up control in bit 13 of the pin
> config register, as on SM8550 and later, but the driver does not
> describe it, so "bias-pull-up = <2200>" silently falls back to the
> normal pull-up. On the Hawi MTP that leaves the camera sensor's 1 MHz
> i2c9 bus too weak for its firmware bursts.
> 
> Describe the bit. As on the other SoCs, a plain "bias-pull-up" now
> clears it instead of keeping what the boot firmware set.
> 
> Fixes: 90700e10d2ad ("pinctrl: qcom: Add Hawi pinctrl driver")
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
