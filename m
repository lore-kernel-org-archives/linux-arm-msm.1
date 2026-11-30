Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032309;
	b=OQYVKMFEC/HcyROltA9dUCCun3fx3QYK9Eurl6ThlLKEmPyvn+qL2lNEQB2CfxK/hYIk
	 5t3Yo3lnNiiBIOAOXaflfL4QMCRrqSGd30P5mWyoQMiZI5z3LhSIxRRJEp4b5/EZlXw6q
	 o46uqy+ysBOc6YGl5pW4/zpn33kM8Sy7U5JNAFduHHdyxp8l7bS5XCPmKwvPI/VgsQ7t3
	 g/55mHQ1WMJbLjMqNaBQH37LlntORgwBsM8UrVFUQiqXAOnKS854jOaFaogKcYHYCHd8/
	 kmok8RCVemeB+r+8T7alCcb6xOKlljIE6U56p9odSIEJs/fBhtrEa/29ztxrkOyRm2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032309;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=;
	b=h1oJDVarUJ/SR/uLOKxabcpG4VGBwqJupRPreUKk9auc68Ili5d8Lekjc6n3H/cQArPk
	 LMRTxyBAw72lC6eH+iGQ7ruucNvtj43Fm8fNVx7Z6nQKSSiG7V+8BCnmS8usa8vDhDA57
	 gjqcznOL7OAMVCks7rnuhIwW3iriAA2wDWOKxrESNyTB+FdgxvV8oMDylwLOJpPwqmayq
	 2bfebQiD3VXAledHZopcPdhI/AZ6/DFFIkvclc/1hbX2vdgI19Ua4Eur13O46S4Y/7FhV
	 UGdZzoa2M5VXItQV5BVZmqUCNP3fXbKvge2wdrzUvxCmbft5BIR899lSrhXb2w36MIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VB4doc3H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bsrm5lRV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB58606A69D
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB58606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VB4doc3H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bsrm5lRV
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XeCP3935037
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=; b=VB4doc3Hb6nXHtQH
	oM9icZ+GWD//q74TQY2fzhi2BSffmiBJwZ5EvZWS9KW8PVd7DWRgcT2XN854CCBF
	Z8vWuCRrt9NRgexmnyhoQRU0ehHT2sNg0TQCDlhHYkefqA7wFNxDtCat+WkOgSYZ
	zhDtGT413ATWkD3EpsfHfVQ4QGz0dV660uYwTRGET3Ehi6T1BNEak6Gd8qTNbzVT
	q42YMwEgl4U+gX/bnrSnQ028vSvv0AR7jWeFy455w+dkOjZXwqRo2RyF5I/eagWL
	1kpBzl/gE2VVPVe9JxUEfVdwI8/yKPOg+ZlZsLUIRnXiwA03scoWxvJmXPMxI3vX
	qFUV+w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyj6gd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:47 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94964828890so94804485a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032307; x=1796637107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=;
        b=bsrm5lRVg5zmDGIFJmfDy6P+ex2d7s7CILhEqL1vuS7/u/32Fxh7X63lfp28go8yYo
         cJ5voM88r1L3eVXisoZD6aZ8EVBkWqdE3DIv8dOvV9/GcQSN7iVXFCxR6Z2s0ogvK5gO
         R0kPuF6//5F0OBhofFsfnDFMN+5VSkiiSPd3Smr979GaO/JT5C/Q+VQVDFlVl6X9NfFj
         dGN1Ld/ZxauxVzZ2V5InkF8lpVkdsDCeyYXLH1jFKZiI8awe3TeD1jdFoLuUTz3KrlNF
         G+t03NNjScko0fAvCTcCnheEGfPnsZSF8EylV+AfLXz7i3IXt5eIKssKJtUqQoXUwosd
         5nfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032307; x=1796637107;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=;
        b=X6Uwiu1PXII3k97cd8V7xpCNJKwnDpk/3ks/Vv2nhFkPaLRMWP85exLYp4VcMmous8
         0cXVCBnXGBuBYGHYVFyVu9YltCClupL43Z+SBrqzQssSjrMEfpmXom3UixfQiqFlZP87
         h2R9qhvMzfmYZBBB0G8tXOcYW0OvKd7zdtoi0MNLFWe5KaH0lXu6WYMfJBzszc37HrrE
         lrgUUE1ZR0tl3x+kxmB4Jo7yaJu594BSkGrn08caIMx16i/Fo8BP5P3SMn0l/AVo98VG
         I7zxB20WXPmmqzn/J2awaS9hxRf4nYkg4NRJ30klTaX51j0RB/hKSRaOhPPOGNyEK/Uz
         xzxA==
X-Forwarded-Encrypted: i=1; AL+hErHZYSIYzwWdbqSfLdOKZ72Q0pOv/DCnuSLq3lVV0J27k2rzAIlwmqWOdaK5DhaRtOddrmErGXYcEkBJkMIz@vger.kernel.org
X-Gm-Message-State: APuU4Z+1VrwjhI022Ex3VusPWYwtRi6JNgokP5yG0l5MBhM0r6VA3LWP
	QiyZdkG5NInC1MNzdepaoMI9KkIctdAWmj1NK5+nZJwjjz4Ls94fHi760MCM5FT/l1iu6XKnJDT
	WhjjlzPs4xgPDTi/fNio+UKAskhHeN8r1OpPsiTbdYDjNwDCOtaDUlSUlgwmLSoIjGv2qG9RtHd
	6J
X-Gm-Gg: AZFdTZd+AiE1PIlGy+DjBFWGV2hPc97PMZSo48qVa8LpBCm7uQ9ZVGxGZ/V6Ce4KkqY
	NvGF61IHLbQRrxJZMVoTulN2pE+KlkCDeVNjEL6nwudhyVv03b9IFIqjwEMSwOZuaLpWTb5/vrA
	eULQlE65w+4XRkTxWOfytpWuRkPmWKxmLQ5xI8HcCDElWFfNHXQ7aZ211lbz2NRX85ALktuuFxw
	FRrG6ufMDz/LPJyJLKTC90KdAW+EIo7Y7QrGcXmU8PGijHN10PR62lcDOU/1klFv0taA0JTO63w
	8crrurC4fSQ7kr5SI5+duJdnZl/yi2bMwvdXeUYY7k019KSeVRVWilMeN87rjlYA0zWb6hwCgT3
	QbWu3VN8Dqv1EM8nMmeKNMrJauPC+bPWpgkn6U4dNklMwtYaYkMtdVe/9ey0dVLAsl6ciLv4=
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1219710385a.3.1796032306855;
        Mon, 30 Nov 2026 01:51:46 -0800 (PST)
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1219707185a.3.1796032306422;
        Mon, 30 Nov 2026 01:51:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1124342566b.37.2026.11.30.01.51.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:45 -0800 (PST)
Message-ID: <d5d06e21-82d1-4388-966f-149e68577c7b@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:43 +0100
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
Subject: Re: [PATCH RESEND v4 19/20] arm64: dts: qcom: hawi: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-19-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-19-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX3C4FS0ZrzEK3
 qgHTY6QwSByU4Y1GdSleCLfIubO/Ok9giA6sIH87+AuAGTBLqW95I/fRPYs3j7cQzoi5LSF7Obz
 YVVARTM/23CBzF/8wqFdFLm0RcPubIkLNKt7Uq8Wji2AIVeky2NCNbR001QybyklLsiVy6+SsAL
 3p5x4lkYbXC63a8lo/jO0EYSz8LbjR7OUl9vxHY7phmcC+zaPZg82/H43qtgz2kfifb6TJM1tVs
 +tvAd8CrDiq7dIHFmR2p5en71Gii0BIHQ2gCIkfqJHg5wRValWGlVzqDHeDIHbncrINdqL8+BVF
 +LDjakCUptcf55tDu2gzIQziHh3/8hULyeJehntTRLP0N+GvmmJ3ehKEuxuiLgm5hGnSV5UW+WL
 n4+9Ebum0Qa/slZg/5WrrkvcSsjO/d9H3CjwoLzDSH0+agn7nZEZN8uU5vLgU+8xWW1xErZH2dA
 RC80gxZ3+WC9//mf7CQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXwj+417TZAhwU
 bOwc57DmwuBNwIZ2xGiySzqfq4lt1I5fJqx0hv/Z3q8k0DMrwD2AE4lrN62CScMkDUsMZwxZkMP
 VCr+xKTLg1EjsYnfY7gRQsXtJgmeKPo=
X-Proofpoint-ORIG-GUID: 7J5oeZYdqz3wNCVu8-rYA06n6ZsYKBGg
X-Proofpoint-GUID: 7J5oeZYdqz3wNCVu8-rYA06n6ZsYKBGg
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d4733 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=EdqLEfvIscyUhf1CPi8A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Hawi the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
