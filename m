Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979260;
	b=RZYWvNp54/O16ZRNsTYQhNzSrdkxu6ZIMEzgaDvVZcacQWi+FVIOtyQRJ2pPeBJMqs+E
	 /tUH4q7DFBOoEZE4PgbzF8kPIioL25qsx+0Gygqv2E3oijs583NhnAnV4m4PFEANnGXAP
	 JzC9F466T5RLPNoWyYLdcxG7IT43UWvNOC5z1EiHzBOJUIDfKStGFoqfDh18XryUF1XGo
	 QdUomVHg1ktdkPNbd16U11m5XKpyMEpgaFLjCtoMBbf7W9cIiMpOo4dUZ8zOkt+AbIV4l
	 /JGmWpJtT2sotbLoYCnXIofdke5C3eJe2MXIR0Z/V0Eh18evCiPUPqW08AXToC+nN6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1Bzk+ChG6gQCKXepcGi/18m4zCXjf2sJBEr6SwkC254=;
	b=B4Qi8eLJkxS7yj4QXDuNSpG/OIkMWpqA+tWm/QL46LqMYWouAIu/LrrrBfov7UGJgUh0
	 SaMty+jL2HyAvOuVjxMhhp+zSsx93UAGUa99bRWGerZngGf2PP6EnDUhgvxH1dmB+OPcF
	 eo2H1KSKMpdtBG0LbRRFXYyvw1BSBugZquCVcZSZR7Vruh373ufnsBkkjnWE3Nmtw9tzu
	 Z2/zjh4VbPDKRbOpyE0eCCXu4Vz1KSKVdK055nylkTHE2EeEVUWRj9rPc2QGH/lX4PJ+s
	 eHfTpeOr8Y/3A+Frtp4RhS4k4iWPvDSlpszmezXt9XyJ4exL5X08Sv1365thlb2OOfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DgfW4q+H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fS1Ec2/V";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7506D606A697
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7506D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DgfW4q+H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fS1Ec2/V
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p88C1473757
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:54:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1Bzk+ChG6gQCKXepcGi/18m4zCXjf2sJBEr6SwkC254=; b=DgfW4q+HW1Zvu4w2
	55J+onpFAqwqvDy46l6o4fI7zRR8Z2ZGDNzBNv2af64M+Ex3lPsuKlmniQwRdoyt
	95L/bCPxSHv6cVbTO4CVHalwIQmi6A6T5nrXMbfNfY8X65Qs+yYhu/QpbMb7UKLW
	lxBasniwFexRVe/6YJZ9lsOTM1pR/HKtwQ4007Vv5S8cC+X7V74L+LR1m8cypDus
	2P3lk2a3WiF+U1B39yFznFe19tlC3kfqhk8OF2UwyZ6DzTUyghFC5ynSlp9QHIru
	qNjsuWXV1UbNVtorzoCl8J4jwWJLjWZwExxGtPNWFmoARCe/YaNlOg2t3814i9bm
	fb2Ugg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf0h8e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:54:13 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc6fc65ebso1146721cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 00:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796979252; x=1797584052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Bzk+ChG6gQCKXepcGi/18m4zCXjf2sJBEr6SwkC254=;
        b=fS1Ec2/VeGTLgIoQY6Q5ycaGl27wcoQGsSrT2+ANqAaI2WkaBtbhEmqlWrOdyUigDO
         G0lf051poX31auBvllPhbYzwvC6x3oEOOv1kHvXtnajZ46bfa2kie6YawqgBkj8ALieE
         /fbrXunzhV9F/8dofQWSpH2Yw7gY4cw1YqOjpOnW5N4xhwu5tHyoC1JGkmfWs0mX0UbL
         rlBmCrBfeLdZNyjgNo90nudG50No9JRqGm2NsS4vK2Ru65rVYZmn9NZsnCkAzjt+QMhA
         +LT4CdDIN6CLIMujHpdIrSvcR7xVT7xbCuQ5N1j29bAEFfWkENfCabQfopKXD7E+0uZJ
         pYpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979252; x=1797584052;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Bzk+ChG6gQCKXepcGi/18m4zCXjf2sJBEr6SwkC254=;
        b=w8+1etq9wRjh+HU40r5kJSVkXCTQHfiEHe3YVpFG0OVKBcAvd/d4Q4CoqVczYXWj9d
         vQ4g7JXQOwn6A6F/gs7o3D+pZRE0Haw24r7pbPhMdw2fpROoFFvCZPMzpjeOud8Gu1Jh
         toyvFpKyy8j7LFT/Ty271cCPy/RKzkBumeZ1aJDsJZ155FifEDeEfv1sloDMakG0X9qu
         zj/tKgOY/d+P2LbKUrMHlcPPpc1X5HUusY4+N67fTkdMQMyUNtLSjlnG+7THJl8bD47q
         1m9+gclXcq3XlvJB7NnGh9yelF0LNatAuk31p0Pho2UyRD6hxuaeWrW/6jDivgKz54qD
         82tA==
X-Forwarded-Encrypted: i=1; AL+hErGEXOVOWgqcC98AsBrBNnQIp3YmZnjIc6R2Hdr/llJRiUgurnqt77+0FXcESNwLeSLBUeERqfwxkhprcJPN@vger.kernel.org
X-Gm-Message-State: AB4q+uGkGq2CnesQVs1DIEam9127vet9H5GT1POoomIo7R2ENEWch+RB
	Apza/JRBKFiWofSGAw5vyNMGhpB4JRIH/ihE9dl3050mcrrEu7TPGgEgLmeGYuuy+JzaKdNV4+z
	O3AEuRPeP+FaxLjNxZ6yTa9gqjpVnK2YPiT3IY4GsvYCiGG25L4/auMyYocSRxTusYfUk
X-Gm-Gg: AZFdTZf31h3Gol5HlVfehFwpCwhiwMbqwS2oMocV6hT4zx+UIrRVYJ9SrOBJc01PpOd
	YFB6/a/neTeiBRk66g+avDs8+EGmalOvrDk6SGBgXzOY7F3ewlTAG3hkb5UWeSy/4pHmoLdDWHa
	gLLSePf+vOypppqEiCRYy5hzjihYXSe9t2VOcKhfRBvgnd/S/O1GDp7MPl66riJZgqx9PG2NNwr
	Jk8KhoMj5Ju+bFPbT34GtYRiGDoGU8YKwlt6VkGFxnZ+KoXEAmzfuSwlUHUQjPDDhXduwC++E/x
	RY0BY2Bq1iB8YYQ8SB7dDUdTLgRIQ4i2uclCZEDAl5e8fApfRhaJJIWwbEcCFhrjh+yZM6lv610
	lhBJICsfM4MDJRi3cRjMp20pPJi33a/Rsodho739xwH+x6uAhIfpAHEn90cxRBB8XQWK/7Ms=
X-Received: by 2002:a05:6214:1943:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-923e4a1bc1amr38893356d6.2.1796979252514;
        Fri, 11 Dec 2026 00:54:12 -0800 (PST)
X-Received: by 2002:a05:6214:1943:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-923e4a1bc1amr38893036d6.2.1796979252024;
        Fri, 11 Dec 2026 00:54:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d097d46csm56936266b.40.2026.12.11.00.54.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:54:11 -0800 (PST)
Message-ID: <79c913e4-286e-417d-ac5e-1f8449af2778@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:54:09 +0100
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
Subject: Re: [RESEND 2/2] remoteproc: qcom: Skip unregistering uninitialised
 SSR subdevice
To: Lee Jones <lee@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Alex Elder <elder@kernel.org>,
        Rishabh Bhatnagar <rishabhb@codeaurora.org>,
        Siddharth Gupta <sidgup@codeaurora.org>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Alex Elder <elder@riscstar.com>
References: <20261210201321.3595380-1-lee@kernel.org>
 <20261210201321.3595380-3-lee@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210201321.3595380-3-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNSBTYWx0ZWRfX28TOnrCXzxw/
 JjYVZvLAOpdOh/LG+tL2VyeL6D7b7SxDtU9BYy4dZVI7PQfNxQK1iOaZdLJ89Z20G0kcpLPvwBI
 S+ti/xwRwJaCbTjTWvPXWTuTFQx8+jI=
X-Proofpoint-ORIG-GUID: 83CgNgglzk8Y72hy5N7fkkS8yThwkP2O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNSBTYWx0ZWRfX3AC2kzr7iQxt
 NRaxYfbX8N/KNCmkZuF9u01VGvI5mgp8UhMZYXGfChLashQZADY4bdo/3N5Ce/tCtARi6bTQiWT
 G1IyJ4baRzAXFwIwnEauYhMcKggZeuKZwrafhSoe6zVOEnnviAAF0PdJC6BrpHsCwP3EymfJZWr
 jJj2s4gvCWJ+JzyUJIGXj3RSKMYq9tsLtp7RBJzGAwWXmyutsQAbjTMiK0//R2uhqYV04eXafC2
 gnylOQgn9/Qa+ti9ZnnTDnOd/7fVAAaLz2fkgnmpyOr9NJtoJaeGM8KKRfiQKZ68x1ZiKQB2Cgj
 EyD9/xcWzfB8IY+Asoo2UMS3Q//eEG4Gx53gAxE+XsZ/i0elUdh4I37sRyf0grfZK9KiPGPvzaK
 NWTeYQzuBCMtW95OQFcG7vLx9Oo7Frh3So+TK7LpX7seYsAXzh0WzbAqRCy6kAbzaEP3K1vKCU2
 Dys8leu+vcPkeR0AJEA==
X-Proofpoint-GUID: 83CgNgglzk8Y72hy5N7fkkS8yThwkP2O
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bba35 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=ee_2aqc6AAAA:8 a=EUspDBNiAAAA:8
 a=5itxl5X9QrTMCbPYAIgA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=GvGzcOZaWPEFPQC_NcjD:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110035

On 12/10/26 9:13 PM, Lee Jones wrote:
> If qcom_ssr_get_subsys() fails in qcom_add_ssr_subdev(), the function
> logs an error and returns early without calling rproc_add_subdev(),
> leaving ssr->info NULL and ssr->subdev.node uninitialised.  When driver
> probe unwinds or the device is later removed, qcom_remove_ssr_subdev()
> unconditionally calls rproc_remove_subdev(), dereferencing a NULL list
> pointer in list_del().
> 
> Guard qcom_remove_ssr_subdev() on ssr->info being non-NULL, matching the
> GLINK and SMD subdevice teardown helpers.
> 
> Fixes: 5abfe5cf0b83 ("remoteproc: qcom: Add per subsystem SSR notification")
> Closes: https://sashiko.dev/#/bug/linux-5594c348-0c41-4482-b001-481878256d30
> Cc: stable@vger.kernel.org
> Reviewed-by: Alex Elder <elder@riscstar.com>
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
