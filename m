Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535908;
	b=xnTToDabhK9DHkCMYEkarjv2tqst702LgR2sAN2/Z8sF0wLUXdJxkivxaOcnn1TpD6fw
	 fb4+TVMyPfgtwaNhoDzoupngMKIx00bxypPtZxBOeEGMLr4DOyahnMAYRlf4lI+3XDhGr
	 fpi+7NsyZfZXA7vBe5rDJGgMFEjIYh0560XGLUweVVj2XpQ3hyotBC0inQgUIyuwZ2CZV
	 bloB2cTN9yZY/PTjnaF0rL7UXE51nn8apf0Cy6kHRkEdP7X36mr8azWxcDh7F6yAypvNv
	 nQ5xp52avlqZF2+3CtC8L+582xH8SuVFzY7SqHtHYb+kCzSSw0xg56i0jdVjCauMd1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535908;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HXsuQ8hnFfSx+p3gy9DP6gu+7xTdHlW16AXAUcNFGJ8=;
	b=xIgUMrxdAhC9gtXlsb3b3o103FYQMH+NZpqZ9aFF3BV69inzeBB03PayxDtz6v0ywGxP
	 uM2zTEi59JuTuEFmxPjUNx1TgPPYQyDe8n2rj3caARft3+h2xG4s7UuSP8Kvp+YRaZwy+
	 aEvgHsW5LxrGMwYOfhSa7vZJd08phhGFA2VSMn4WJkY5sxqGYbCLaDaui1AELr83o6d7q
	 EnjaecSBlbBaDjqihl2IUgUTnBXMn3D/LKYgZcL8Y4GUfxg8LDZU4ePEnN4G1zSjy5qzn
	 FP0A+haMifm0spAmK7XbkkaDgHcvkc0V9N2Kr3Xyyx5g5EpwwVHyuCZGgWRyPYcGn4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovh3MWRd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZDcZO19;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCDD606A691
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 09:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DCDD606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovh3MWRd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZDcZO19
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kMPs3266697
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 09:18:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HXsuQ8hnFfSx+p3gy9DP6gu+7xTdHlW16AXAUcNFGJ8=; b=ovh3MWRdPXgmsW6U
	IctcE9o0n4b4kMnChXWLGfQMFV+v5OFVA6gb4llRtFaV5D7kLnbHyVG2KHbqRu/g
	8ggwPTGKz5Sul/uNGBHP8HK6W5gPBQMfQvU4GRhaSw2A3FRJ95jHTSViro+tkBzA
	DKKAkNJq1nZZV53h96gUSJ7rjQk9MT0KddcELZ24Mf72FlQThJ1JaJ2+xmNoMmxu
	XlWtSGVFT7xlQU6JeVDBQggn2EW6S2t7jR9WAeeE0/qMfD6zunKZ34u9E/30WDNy
	6wjmhnpLx1vy5RtazTwP2830iKx5tAiD9pv7QkRnWAnxL0L+nf9vxIcDtey8o08w
	TNClhg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kp89h9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 09:18:25 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bcaa0b4972so789300a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 01:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798535905; x=1799140705; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXsuQ8hnFfSx+p3gy9DP6gu+7xTdHlW16AXAUcNFGJ8=;
        b=bZDcZO19nHv1hBHkug/GzaKWy0jFYqKM2uAU0G2VMNjycIi0Cv4sYjGXJDitc0S6xu
         +zyIRCdd/nrQ4idnoAB1Eh3qauhUi7fjtfOA5HeG8JBJrbx/iQCc6fEmGfw1QsXNyRbA
         lkbovmfluvP2SPtQaW8POzVapyvCzXTXh0ZgWP84zStvaxMTW5z0XCZtu/Bl0jpfKVMR
         kd5HTRB5ESDoGeJkUnaluKM2cCzbwKNxg7igmH6abc1wJD3FXLwyxvQA4ORHV7tMRjsg
         +/vIIaF3hFrwuKa1RiZYnLEoHM9vlDl5Z3nxHbhHaInHb3Agq8f32PBI/yISWVkeKYw4
         TrUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535905; x=1799140705;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HXsuQ8hnFfSx+p3gy9DP6gu+7xTdHlW16AXAUcNFGJ8=;
        b=2D1k6rc7j76Yal/KkV+X20Q1D2F54zEexTZ6FwQhx+T+vmliKdIqgIZKvw/fK4rOnk
         UVU9/VYpaz4Wb+fe7DryvDs5bZhuC6xS/l+vPnuRl1FJxROyGpXK2lGdgXc1EhQVvm/8
         tIVxftQI9QOLDBXAuSMvMnADIMcMLDuYF4nsT8tNWlC4ybaQtvCOZZ1pVSShAFCmq6cv
         74VTZZZeA8rsS+1Dux9/r+gN5t+PH8hIrBsLgDmctsRMHUc9d/MYsjdd9/COX9UGtN9M
         J279WFk2HqaxNUuLUffALeaQCvkpmxmg1AjsKcEnVka9ZX5ge/tYAu62xPhcz3tiiPov
         nsIA==
X-Gm-Message-State: AB4q+uEUf1y9qBIsuySIolXG8n/qf6BmDhfdU9hk64R60LM0lAYKDRYL
	DJXgZDvoI2QzMymU58XWIxMcHJTSDR0tr5sCMRWsOy1uXxQB+Jv8AUkXa8l+lxmAd+nWx/75062
	84JlpI0eZ0U3XGeBBsJFw5JiU0zo7Ly08D0eonXADVgt16KUQOcPB9D58qjS/iumv1AVL
X-Gm-Gg: AZFdTZcHlYrhJnlE+/7ljqVRJzj58VMHUztgpo3YyBXc+UiiRg8FCE2zMzcAdy+UEKU
	oZ9hDms8CaPwp7BDJpK9GXgLwo93UcDwjGKXMiCWQ3VpCf2sAMZtEfuT/e2r7eT1GZNz2mk7k0n
	pn6YzdOlmJezoixDY0k5ftNSoSkFPioxtLbvSOpY9P6Dr3cxmOGtHif717DMhUuMgadqBR4Y/0Y
	wgPSnL0To6ujiXyq/llDXgNnJ0G0SvSDtstQ6FMZo0yw7Pv/uyji4jxzK2EELQ+/uVyezY5e89z
	uvnxWicsfWJDEbnsajlnV1OvaudNUSw0DNADjShb36HRrYOnMLHbrLmBfHucEOM5RpuhwgjpZjK
	Jz91ix41tN19RrxlcqhOnFTOdD/HkZmJRE4uIBaRrfHbCgUBLmJNrf38Cj+sIm+lP0/4T2cmAAt
	I0qCt2aMBP8SzWiQ==
X-Received: by 2002:a17:90b:3b91:b0:3bb:f479:e25f with SMTP id 98e67ed59e1d1-3bbf479e3d6mr19215804a91.8.1798535904724;
        Tue, 29 Dec 2026 01:18:24 -0800 (PST)
X-Received: by 2002:a17:90b:3b91:b0:3bb:f479:e25f with SMTP id 98e67ed59e1d1-3bbf479e3d6mr19215780a91.8.1798535904152;
        Tue, 29 Dec 2026 01:18:24 -0800 (PST)
Received: from [192.168.0.10] ([183.83.136.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm47079670a91.1.2026.12.29.01.18.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 01:18:23 -0800 (PST)
Message-ID: <f524c20d-424a-4cea-b622-417b7a7fbf66@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 14:48:14 +0530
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
Subject: Re: [PATCH RFC v2 0/6] Add support to display QTEE/OPTEE secure logs
 on Qualcomm platforms
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 8hAt4nBs92dZ2jcbpvSvmkAC9XmZP_fX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzNiBTYWx0ZWRfX5n8zFncd6d+k
 C1A5EFJ8iC2nEf8C0R3hEsiUeTLtuzw+/Ro5dzeSnO4ojtD63MdnfTKRlHkXt1hmugRm8Zl0eOi
 ijK5gyJA06pZewlvTDwYvpHnNQREvHM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzNiBTYWx0ZWRfX80pV1yPCdgLn
 Eaeh6CdnW07ou1xc1LIcVjhykNZQB6s2Lo6q9HHuM2nqORG7ucE85HSAh+ZdcBhZVrxsAHlP02T
 1/mZNHzEps8PrpJyYnBaypTaOSDAcXV9QGtnQJvBIp/qR8cTuQ6CoLl4M4RRrKsvElw5UHWJxzb
 CKC6uY1KCKTenNAC5rzCAv1f9crUCttSE9uPeI2V1HpqmVwHDv7jJRdPNfWnoN5Q8Nb2y1kTVhk
 Sp1Yzf/2Jp/QMZ1Yyy2E/l2rYP9bbtZmBcunRb5WxM6hEjYpZhhBwM/qe+9Z17KiHpAc1Rb53nG
 sc/945/CIGp45DqeF/2sgmMj/6MnhYcNCJ84xUBggL+6O77RZacG4KvKiCPhVOTFgm6EpPDEq2y
 zLkcDg0KN3z7shkqRVphnu5F5dO4S23VXi4GHw8R0X4tCqDIdIQInCkWXijPut0Mxn6ySpiub2a
 PVx/sgnrYyUyCMfzSpA==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b337ae1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=5MaM5hWw0NzqqmtQ3QwGTg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=TAlGfWt_m2boPYDmJNEA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: 8hAt4nBs92dZ2jcbpvSvmkAC9XmZP_fX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290036

On 29-12-2026 12:37, Kuldeep Singh wrote:
> Hi,
> 
> Qualcomm secure firmware maintains diagnostic logs for TrustZone and
> QSEE applications, which are useful for investigating secure firmware
> and application failures.
> 
> This RFC adds support for collecting plaintext TZ and QSEE logs
> through the Linux tracing infrastructure.
> 
> The two log sources use different mechanisms:
> 
> - TZ diagnostic logs reside in a firmware-owned buffer whose physical
>   address is published through IMEM. The buffer size is described in
>   Device Tree.
> 
> - Legacy QSEE logs use an HLOS-allocated DMA-coherent buffer registered
>   with secure firmware through SCM. The buffer is retained while
>   firmware may access it.
> 
> The driver checks whether plaintext logging is permitted and
> periodically collects available log data while tracing is enabled.  It
> tracks independent consumer positions, handles ring-buffer wraparound
> and overwrites, and preserves partial lines across collection intervals.
> 
> Complete log lines are emitted through the common trace event
> qcom_secure_log:qcom_log, with the source identified as TZ or QSEE.
> 
> Future work:
> ------------
> 
> - QCOMTEE CSecureLog: Explore support for the separate CSecureLog
>   IDL interface using QCOMTEE memory objects and SMCInvoke rather
>   than the legacy SCM registration mechanism.
> 
> - Firmware notifications: Explore event-driven log collection to
>   avoid periodic polling when firmware provides suitable notification
>   support.
> 
> - FF-A support: Investigate FF-A-based memory sharing and
>   notifications on platforms where the required firmware
>   capabilities are available.
> 
> These are not implemented in this RFC and would be considered
> separately based on firmware capabilities.
> 
> Tested on kaanapali-mtp, sm8750-mtp and glymur-crd.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

I've gone through all sashiko comments and it's not design change so
ready to fix them in next rev but before that looking for final
alignment on the approach and will fix sashiko feedback later at once.

-- 
Regards
Kuldeep

