Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029198;
	b=CEzjLJa+EQ7IQ9GcdShPJaV30zOOEgn9ez9sFDausFBjQrB4BUfvYELD01K3OBKg/KOi
	 55LxZiY2CuvSbEmVAvV2tbdRscC6eJHRXNUxXMpwcUiSf7d5o2zqQzvCYV7h9eNME4pL7
	 qvMRg/8zzfX+U+NBsQHtpHIx1o5oSQKbH7gO5UdvdUv7i+R6A3R4z8F4hFxjUlmUf7Svr
	 wtUsyFjegOwaivAMYjlRV0aTlzW1cBMG7/l5hukBklUd2laHHw5jzccvvXnQshKuuOt34
	 4ZjG0IKA/+jBOTAr/FqnyulHcEbcGWOTilxZL5smGoWf9b/ewxC73TuxgwCOHFUx08A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jzbBLJTF2/FrHqpnMdLYz5gg7G5cSs9VBWRugFskQ3I=;
	b=xqsrp9uBF3wV9D2G5frnG1w6aefoCpg+SpkpgA2RDIiJuHBZEBfMj1V+rnVBX55woHI4
	 K7f+EhJotpmfL0FwrVrZwVAKHQyqlHJkKoWyJ1E21pob/kLOKC4lZRydMNbYh2FWb0IFc
	 GwNYBS+YtBPL9pim+aHLx+dKJyudTY1VWfHfzKyfO6uSF4ARQ7mOlUp36Jas0UT8K7Ipz
	 ydlugsngvE92XBgd0lg2Bijwz2GMR0YdoLKxPXUNucCoXdbQYAMOjjtn4SSJDNcJWwgLe
	 MjNAh+XwaPldczvfxFCw+APpqg9pZlUYLAwpJ9HsA6ohcEv659I0XrpPUge9asSORTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ENtwppQ+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bGUbrRhf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7880C606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7880C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ENtwppQ+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bGUbrRhf
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU6n3Y71639116
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:59:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jzbBLJTF2/FrHqpnMdLYz5gg7G5cSs9VBWRugFskQ3I=; b=ENtwppQ+w8KbSaVk
	qpbo3umMrI+w/BKmBPCrwRlSgJemg3Y2wye4+P7YdvjwFl0W2VNOJSSMuZro+BrA
	Qx79E0Sfpq8VI/Qkf5M2GuXJWOT8mBaBy/hYES9ESjDkCgW92W7m1N0BKmX7Sib0
	1bx0NTF3erLQjkVsB8CB0hLHx0JGICbj8k/6FHbE5SRdH2M2sJBMb99NjPCi0/Mp
	5oFOJV1B5cWAVrHaVedhD6zZyO3IrHKktzsVNoZBQ5m1FF5esZ5Slwz6fFC/BUwK
	lkxd/qmnb0zuQ84wrZmponNLZyA0gwBoa7gEXCfW5BOMCkcH0dJom0Iq7bqyMqgG
	+mFhRA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477ggc1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:59:56 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b55f4f3bb8so6129896c88.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029195; x=1796633995; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jzbBLJTF2/FrHqpnMdLYz5gg7G5cSs9VBWRugFskQ3I=;
        b=bGUbrRhfAyI7pE2Jbkz8Qh9nZka5Ek5bsVtpny4pQrxaQsXeLgqAlCTNntJZICiii6
         ThEU/PTaDDyP6CAQvA4Qvk3ArZkRSNCjIC4zm75easHDkn2m1YsqksYn5zA7vZU92IvH
         vWqH/MHE6JhmRDC1A9egVEAPlyvz/2xiVZ6CBturh2VDIwUnMdPFUH01Mr1/Tmah37nO
         n560G0kgypa3xGQW2v1T0nHjXan6jLPHUGYR0s8Xynq0L60YgyPuj2jbrBoX6sRxxQUw
         0lbFU/PmN5iJxkTbOdSEluw617fvzhgt1FW2ViDHBvxNAKRBSWq1iLU5onQS0AooKhSy
         IItQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029195; x=1796633995;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jzbBLJTF2/FrHqpnMdLYz5gg7G5cSs9VBWRugFskQ3I=;
        b=r1C5oqrCp5oo/yYdQGr23ENuzBrFfcNgAIc27KvXB+2gf2hPy/D9gMhBzdNWjUJty5
         DZajDMBcjHYahgnAMN1AQUzT61EdjQkoKEml++mlabDT58ylqG5R4aiu4HBYiMHQVY6Q
         g0I94aQ0BjKmVO9Xf7QJYCsaPlriQH42muGU2cefj5IzC+BgJTj14Q/1GRuXHy+tKLi5
         PQ7Kw6wnnHApccFbiNiug48GjchNNc858R2mP1IEiqmCMJiXJrnrWQiB55/YWFKCl1Pg
         F7NGSzPd6hya08BaXwDBxpmp9evJnh3TexxFDpkmuPmFTKnZ+U1U0G4UA5Io3bAoc0Hz
         NFhQ==
X-Gm-Message-State: APuU4Z9IvtPbzevhuRz3pvNOu8h4CbFzLu4+yWhbA0iJHsNGRs5hU4sa
	5Clvy4T2J7UOdr3+wN8oJ5AuKGTxkTfKU98XUVF6faFp92KjZoshq6Z+Xu6pwl2lXcB+Xe1vlYh
	1rWeQy5lBJL7QGJ/qRjRj5S9FKbHQFcWE03oXPrNypXmXBla9uErwQyFKVdT21gK9Zsma
X-Gm-Gg: AZFdTZezLNV364DutaaGXNfAiqdAFPn1cGK/5KFpL2sR20vNEvSZkqxJyelxEjCM8sz
	bAnqtek2ZMhDarloafRNrnzSfE3sEzHZpc/YJgUGRodU2SR2i1QGbH4cHSM3CCMS2w8X0RtZKJX
	LsA4tSS1wZADjnU+vmX/+KFh6dttS4iXAuqIeMIEIrX/JrTni5LMRuzWKAdIvJKdB3YaKyXiCrx
	GfA1ozEB9lxON1PRGKHZYM7+BgRWZ7qGN0FSvvI2YnZBZF8Bt1B5dn1NnjlHyR5d7bzNNiUPnvQ
	bZUeL1fZG/cDOM1j5LO9qoNvRAOK/emCh2yu+kIWok1ZCgrt/uutXQz46EriOXCIE0JYd53Au+5
	j4V0XoSaJD0AjC54HRFXtNaTR/WEeJ8cvcyWpoazhZDh09y8fs3AF1E5eK/KWFBwpJ6SDgQPW3L
	gD8hY=
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr31611132c88.40.1796029195349;
        Mon, 30 Nov 2026 00:59:55 -0800 (PST)
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr31611108c88.40.1796029194890;
        Mon, 30 Nov 2026 00:59:54 -0800 (PST)
Received: from [10.217.198.242] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm71084366c88.4.2026.11.30.00.59.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:59:54 -0800 (PST)
Message-ID: <25559f87-6523-418d-8eae-a268f9f59dfe@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:29:46 +0530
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
Subject: Re: [PATCH v4 2/2] arm64: dts: qcom: shikra: Add CPU idle states
To: Sneh Mankad <sneh.mankad@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>, Marc Zyngier <maz@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Anna-Maria Behnsen <anna-maria@linutronix.de>,
        Frederic Weisbecker <frederic@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261118-b4-shikra_lpm_addition-v4-0-46ee87e22576@oss.qualcomm.com>
 <20261118-b4-shikra_lpm_addition-v4-2-46ee87e22576@oss.qualcomm.com>
Content-Language: en-US
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
In-Reply-To: <20261118-b4-shikra_lpm_addition-v4-2-46ee87e22576@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 3qhmthkFaSJi2u0VdIE4Wwh5t_UNOENP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX5spGcuXv+Sih
 u+5dSC/EWF5uvNcrj2ge674mPjZo2UjeKj1vpXAYBix94kJivBOi3VGpVEggT77yw4LDL2KVppe
 7IoxXjHN5Rw33nsAskbjQ0+eYITK2Q0=
X-Proofpoint-GUID: 3qhmthkFaSJi2u0VdIE4Wwh5t_UNOENP
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d3b0c cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Xy0OMOTbuvyND8trdNEA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfXy+YhYrqCDqUC
 kf/O+5NFyGprw632XHpO+ZTanD7UBgLW2rgHVHUu8OVYk+VQFKF9pxIEKMbMmGv6J3crbfLsg0K
 ewq2egcFSyNJblvoDLFTfY8RTdrOMNgBIP7AdKw/oJJ5zbyX6PK/4nw0At4yLmnR3RcLD2BfqDD
 +XSE//vDvGl5wRm5MHQAL0Fy9Py8L73LgH3wGwJecYI0TJI0rFeyIF/Nzs+HdvMVE3OH5Ens/Nh
 gzOAR11sr9Hiy6Rxx16kbUwZ+LW2fu6Qks8UpguyztwA3yl+VSFrmSvgkA5/mtNgMvZxcxUgqB9
 zvqIRgzSw/VGYjJ5dt+HhJcfDbSY/B2afil1cEizeCkIAecm2rf5O3vqLR9NQJkHYXqUQz4ExbZ
 0c2xtK36qLHMwGvk9tjYzIC6BD8lPBkWAs801n5g8LpolAwIo/Ow7mkwnvdpmzNHi+5kIsTY5+3
 L5qDsAEwWPtnxIL5iPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035



On 18-11-2026 11:36, Sneh Mankad wrote:
> Add idle states for the CPUs as well as the whole cluster. This enables
> deeper-than-WFI cpuidle.
>
> Remove #power-domain-cells from MPM device so that the driver follows the
> cpu_pm notifications path to handle RPM notification. This avoids other
> probe dependencies that arise due to MPM being a power domain provider.

Reviewed-by: Maulik Shah <maulik.shah@oss.qualcomm.com>

Thanks,
Maulik
