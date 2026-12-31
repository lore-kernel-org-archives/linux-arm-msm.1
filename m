Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722361;
	b=DyInffiw7omOoqCKNC/loNhoecAE0qwnYCO+whV45PV5vyIUm+TRf8osjZebvPgYqDi+
	 L+Z9sqwAyNe0kk7hDoqDHoh1HUFBimPHQ8slTs+AiBX3f5PFHlhqwmFls3eu1fdCW6Xyj
	 isBU3UUt8qULeoKUXt0rtEkt5j+N0HXEEPaMR3cFdH30g8H0UR+bbowwXpvrwzwv+jKme
	 Lez4VBuLURafXp9rtFo+eXclx4NP+EX/GiPPu6gvj41XPKdunJi2y3js01IJBC9N1+6d+
	 8e0hNpgH96b9A3h00G6B4pOKB1XxF/U3YlhbbH5UR0hGqVou3Hhft0/kz9eCbW1r0pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ywowfMwR0RbXKlkUOgsfTJKtNBz0pH/Jf3ZLEVR3a9E=;
	b=c3GFVt4eLG0rZK7fMQbybKOIyGDCeEeBq2cQ8YwLJIov+Ql6lzdiHD6iaIGKd/yza4RO
	 t2EKYjVuRyvhODRK+GlhW8u/BJpvrIpCmBXZSvzU50m68ZqB/CMq+M5o3FhkxnccZJb1X
	 xhQECTllLwbLU3leADDqrLPOIQy2axb2VIKK25aTrg2OL7S7kCOKiFq7VCOELUH/kfCxi
	 z1Tl2cFI9abi0oscuHw/2rPopYyXHODZv57Z9tgGQ1mFli37yMvWAsHRZMDGVO1bZOpZq
	 9fuOnf+YKSiusyIM3Lg/nTaRS17gZczKNl/vy+GdTv2wW6vgwVvkubgLQAs8CU7I6dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W9z3t8vz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j6+G6uxN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8977606A685
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 13:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8977606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W9z3t8vz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j6+G6uxN
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfrgj3021332
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 13:06:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ywowfMwR0RbXKlkUOgsfTJKtNBz0pH/Jf3ZLEVR3a9E=; b=W9z3t8vzjYz82hLG
	Fwj/iyOgjA7JItay3xwP5l2eaRJTyaHUnExZCYB2QVRaWTleLSZP5u8ZPvIPpLlE
	UXa+uh3/cKX22darMhrW1ry7LHXdUgQ6MWG+OnzOv5rFvIGv13RhZOzO/LOSAALZ
	hUVXRhELwIyks181gNNtbbTKodyXXjl0b4Y0swisT65TrThsD8iAwE3YzC5nlp+j
	vZB6ygE+J8IxGctRh1xS8KJ5StP2gV1r4PZLZCaz9HejwlN/qAJ+m3PNk0gQWkyE
	ogeiLLsPagaNbzAJrDTyo8A71H5QboWbmNnwXbTxTjJM4MT73wAMtKv6EyQQLcGy
	zU17pw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcjqsggj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 13:06:00 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso6379032b3a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 05:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798722359; x=1799327159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ywowfMwR0RbXKlkUOgsfTJKtNBz0pH/Jf3ZLEVR3a9E=;
        b=j6+G6uxNuRrDE0T7eXnAq8uMM73a7O3kdYtCiSKqSkkSDgrGmveEPeaj5tnwQ5T4Pu
         VtoFYdDtbeVcAA1//srw583CnCZnWtMvmdigbY9qz6xcqzi5KsYD16GhcS6rv7XfDBlw
         GfsT8O6oyWWMmuVDWGCA2byuJ7meSHFlnsTicWKNKWSPZw292nBa816pHnacAGh+fITL
         v66UUJ/WypJMWpPrYGCkHjCa2UfVa4/CHBfRlfUSnPNJgqp3PfGocwh6W5yRSSMUHszr
         WLuJVTWv55I/rpjh5xdENOOSu8ofZ5SPMHJkRztR4uHVVOYbdlXO5oZ/EPmH3ZJAOQKb
         PQrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798722359; x=1799327159;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ywowfMwR0RbXKlkUOgsfTJKtNBz0pH/Jf3ZLEVR3a9E=;
        b=gXOtReP3XKtEb1SxkOgKiv1IbGDF1fhWVlAY3NmRwRz6j17ZNM+8zxji299ueMpziu
         lIhZyL7KKYxRis6InmJt7Xi1z2grZQinhwiyeBpbqNAhEP/w1oqHyTmMbAGO0PaZslP+
         lJ0hFQkKtx5Alht5ydvVVpwkrOCxgqXmEWmwnJCKZmLi6ztBSskAj2oECs6Kr2vm8LIr
         8/TFrx1DIKsuKO4sZOttT7yojhW3Gnt2kUhCwOUkUXXFhETZHaG4eQ2kHSTviUMqc5To
         AB/Cd9TZtcSge48yeeNTktVKmVOG9BNAQbORcOhgIqvBMfLLU4U6nMeGWS3Q5LA1PlFH
         k+cg==
X-Forwarded-Encrypted: i=1; AL+hErF/1Hg6+cRMbirdHjN/jZK6qzw7Fas4uoTr98Ry9G/UVlqh/FmlgFc+1KvHtq/eRv0sXV8ZPp3yQ3JUMz/q@vger.kernel.org
X-Gm-Message-State: AB4q+uF/iyY/3YRvDmVrCGxNhCvtBTlnlUcJHLGeN6fan3ni3MpaKhmg
	BtH3KYZnnKqbIl+EQ5dHhQ6SSBThu/6NERjOpr0Z+wNhUiKHOhAA24e663amPpfr0+MoHvkfGTE
	ogj5rrhp4khuUca838Ees5g8kioId0HcXG2BZT0bSKXhv7Rn9sH+Gh+s9hztnVm9GFRpO
X-Gm-Gg: AZFdTZctiPCDlE4vEE/1ad8xXHhAriUVPmK7whnOiCXwzKomf+LsfSya7C0R3C2TgTb
	L1/aXvEz+1Sm62XtPzv7zg4bne1ozpwYQdE9KvO0JEAyuwoNBZLBgyDiWrQ1sZKq/1gNB+3k9gz
	jiL9yvwRVpsYKn6p+NVm9nOJN6mXu+bappI0F8SAZdA5qidHWdrL4vUk4CxQkyN/wf9DETa9wsP
	IKsmRPZP4uZiRUPE8PB5NQ3Q52VZTxcFwlRgatZFwLVYJwB8yDt6S8whWUkgIxEGHztSE7DBPm3
	vzdS2C5i/W07ENjU44MTGJMeF2M9OVjsdwP0dIZ1JpEu4Wi9XJuBLwLKUlLWiELC2fQTUsKbvsy
	KpeBEVwy6kqQtoXeRE6UYwMqcH3TuHOr8lSOrjLCQkUTqi7yTM7xVKsiRjHOoxQVxYE1hFibR+C
	BT2ObTQPqVuXMN72Vmn/Aot9S/AwPJ7rL4Izqd6IvcZYz+5vCIwzYwynycotkzI2eB1Rp2AA==
X-Received: by 2002:a05:6a00:4c12:b0:8f2:3e79:758 with SMTP id d2e1a72fcca58-8f274da8e09mr22068655b3a.45.1798722359449;
        Thu, 31 Dec 2026 05:05:59 -0800 (PST)
X-Received: by 2002:a05:6a00:4c12:b0:8f2:3e79:758 with SMTP id d2e1a72fcca58-8f274da8e09mr22068632b3a.45.1798722358933;
        Thu, 31 Dec 2026 05:05:58 -0800 (PST)
Received: from [10.79.113.96] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246287a43sm27298289b3a.43.2026.12.31.05.05.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 05:05:58 -0800 (PST)
Message-ID: <359ae927-5b74-41af-bdac-61a8fc1e489a@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:35:52 +0530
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
Subject: Re: [PATCH 4/8] arm64: dts: qcom: lemans: Extend TCSR register range
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
 <20261230165239.3626774-5-ram.sargar@oss.qualcomm.com>
 <20261231-peridot-butterfly-of-advance-f317e2@quoll>
Content-Language: en-US
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
In-Reply-To: <20261231-peridot-butterfly-of-advance-f317e2@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: OEIi4PZSn1itBvsQFLqqvNyYikhhzbBw
X-Proofpoint-ORIG-GUID: OEIi4PZSn1itBvsQFLqqvNyYikhhzbBw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1MiBTYWx0ZWRfX3waeaw0+Rv3G
 FIvdm23cmAu4Ke4dFS5oCUo+xloYpu1/y84NseN/ENPaOpBtpaDHa5JcIBYPdF2+J/ZsQcUL+Pk
 wAz/GJQN1NC/7YASvWrvTHI+BIxWvyc=
X-Authority-Analysis: v=2.4 cv=QanzLcbv c=1 sm=1 tr=0 ts=6b365338 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=0_mLQttnLq-U1Ce7aO8A:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1MiBTYWx0ZWRfX6qhoh1N/L8vh
 bEooEymksgpmrCAatk9BFLlKLs3FhmyD0QPEY/h6lo+DmQtpLVr9+Sa6oXbe8nDk248Lv1+eFz1
 xMiS+BDWY8M3dkPEh3PfhqcDCX4dYixY5vzfz9eNYPSh5sh/G5rshSS0PSjQi6mPaUzPod5K4+a
 VCEJ2gR0R66LDeKvqv1hZDfNSI5+yk9xpmcN1oULZn30bFohkb/oQC0pJ0WHvSIeCAF0Wogfa0v
 9iOPvS/xPjI0rzjkaGRvmE0EU2MPsaNYbajNISAGtM7fBhhzMpkvImF87HlfKFaui5VZIDM63Vk
 WaiLabgU6B9tepkfz0gHfSvdCAxQsV8kv7sns3ygxHKfSm270Sb8sXd7ANACGB32y5ed52EWrhQ
 x7+J/pRucZt/mSdjArYURdgu2iLXNZfDYhuTXDHElYM2a8gCmqZ6EgX0KviBfxJfqmgmTCIeaS1
 qm9gvDRraYATc1NwjKg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 bulkscore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310052


On 12/31/2026 4:04 PM, Krzysztof Kozlowski wrote:
> lemans or Lemans? SoC? Please write consistent text.

Agreed, same issue as the other patch lowercase "lemans" is
correct, will keep it consistent.

> Additional or simply missing? Then fixes tag....

Missing, not additional. The TCSR range was undersized from the
start, not extended for new functionality. Traced it back to the
commit that originally added this node:

Fixes: 1a82fbfc87fd ("arm64: dts: qcom: sa8775p: Add TCSR halt
register space")

The same under-sizing exists on monaco (patch 7/8), originating
from the initial platform commit:

Fixes: 7be190e4bdd2 ("arm64: dts: qcom: add QCS8300 platform")

Thank you for review.

Best regards,
Ram

