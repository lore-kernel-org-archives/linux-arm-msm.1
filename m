Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028672;
	b=dUQkV1c5sYvCGP2K4tZqzQp9mddjhfzkzn0THywAt0u8H6cTpXnx0KKyfYPF/E65BRxA
	 TKvt4jsQFzdR7PxFrDhMxKfrvxUXbtSZkyDi6KuegqS2dJggs7mMjqeM0axNqDt2ENz52
	 j4r/kdX6dDzNej6sJt6kxNxVY1T6rJulnYAd3YRQmrTV1PaAMFoq4+I4Ma8uChyrum24a
	 8FsLgFtsy+9baZE5wHbWAtuBdbcIkb3GaFKFOx152xX0HqtJp/ULY17KrWl4xAUAKW29C
	 CD+1ESFdnawPnsvFTcrZ5sTI7hpckisTZT3GhAO1aP3DxiJQ+B4zF+34A8WAqGLpmUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MqiXHIod0YjHOWEQC6Gk7pwbj4m5L43toYWRlgzHyeQ=;
	b=NahmuPl17r85VC3e4CHBpGLdohmC2P/xLApVRjjbDoQqqIO1ZVw0XbpY8hBAqezF5ILA
	 yUzDj5pAsxsNzWIHBWaNuuqcVbdvHBInJMaWI1p/abhT2I/iwYHMchzip8T6kZGk/jIYm
	 +1QbGE7xNnLUjahPAVHMuTdmKaauzyEwrt/NXeByEwruUZQDXYPuy9aaFh+Ion0C8+fYP
	 djjuKM6eI5d/khpRk1OUGAIafCtfxeAlEFwrmZUe8/jAhbbWaU8tezko7P7K5VbYSF2hh
	 B2SWiUSvaNWSx1zTtc14dR1EPyg/ye0oYvFwC5N1DAzXkfB3ebCCPo+DoriAVVADUCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HZTCgfHk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1ziOyTP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B60606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44B60606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HZTCgfHk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1ziOyTP
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7alFx1461859
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:51:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MqiXHIod0YjHOWEQC6Gk7pwbj4m5L43toYWRlgzHyeQ=; b=HZTCgfHksmZq0eZo
	kvdQ14okioqGwyJE1T1zzE5pW5W5VjQKdS6SAxhNd6nC01Yz5750NEV9qzuOc7Xl
	C2pS1kG7gFMUus5bngFPHRdTQ1azyHB7+XjfXb/vchdB5ZkSeAky3fqZ5MEwzxpi
	z1BQjMKOxfkwaHU7dJt+xLaMZRMOTKR1+ZbKzVFjupDIaSNC6n7GPRQxzswDZeao
	lPxpTHqBZK5IVasAYyeis5Bad6xTIOZj4ZMuIjJwd70+Am1U10M9BXDDyrOjIK42
	UQMtA0XfrUrl8fJtSDM3Q52FmK8ljoRNz7STp5d1fX0+SJFu2TaNupzT2cwyWjqB
	gKnKLg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfr9mh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:51:10 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495f7e03b9so91772285a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028669; x=1796633469; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MqiXHIod0YjHOWEQC6Gk7pwbj4m5L43toYWRlgzHyeQ=;
        b=j1ziOyTPE235VdwIC7IJhqiQi9Lc+fCYbMsNji6ZXSDThYmJym3Z4dDsU8MRRitiI8
         TX8l24wGnbaIh8uQUBPChbrHj4oeowtgE4ftai+Vddlg5AScFY/8rsPBYvkVeE0PCsfU
         TMJgZOTEI/AuPMMRDTd7YtIxI3CxUw7ooeiU7sAuYYsQl1l6+ADDSLtExJZY1fy4luKK
         WgCsDbY2yLW/AQVCE4y64EqIE0DwzD5R3IoPBjAXglBV0ase4jOrp8knaIdOhCzNPHXj
         Un7+wlwXCmS43E8+2E3ta0Aaxsh2LFmv1WpWvJzjWOZlfei7NhNXgK8DZ0hVfYeVHA85
         trxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028669; x=1796633469;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MqiXHIod0YjHOWEQC6Gk7pwbj4m5L43toYWRlgzHyeQ=;
        b=aKOxBe0QMj+sTx0l9dPtNByC6zfbkOg5/pcMDVEfk8TinVEA37dDTYS1D3OfKVCP4p
         QDmb9wxcwfk6O/Wfl+00LTyrEde2/DeF5l+F15XaprJU2V0JbnMPq44QGtCs3YyJiOix
         WFXlQzyfh7VTk1g8+onrwKvc3gAwQckJizL1Yt0g+w1/ESGReLePvEcqytNgVW1noQMk
         URNANPCZklwlJzFcyqFzoVMxFc+hDR/9M6oUs57Nl5YolTr/PEu/mSd9tPZwXPvlBfih
         l9vYOakbauFszkdB4Uqrn60RgycyagB4MWmtWgPMuJITQ0usVkDUw2huYOjy3k8xxs7a
         o3nQ==
X-Forwarded-Encrypted: i=1; AL+hErHs2evnsDMcuJnGzfUUP1dWKvxWyDm99cmZ/hcBJFDag/rnvqCQ4rTA1tLjuCC87oFQFFlj2PVEjXYc4lR/@vger.kernel.org
X-Gm-Message-State: APuU4Z/MsvtnUwqGJiYFpAJRo01gqvE7bZXdQXbgZ/rWOx/K/GTe/m7n
	MMBj1MSHCtcrHlCECQsrY+5qej+N7ozfI/nW/T3Ulvs4lY9qAW2qgmm+nTw9twQMAp7wcrge4Ax
	TCfrfe1FANvGmfIrCHwG3qUYwsvKgXO/ZPbYxepW154edX5qM22jipaFI2i9W/hFJbxSS
X-Gm-Gg: AZFdTZeRV1SLwfz1Hs7jvyQSiaJaFW03AwyuWF7CILHyXt4yRgW6A2H33jvOPiZRjaE
	h/W2eMj6D/lq/kf+7lBcAKu6PLrrz0ErAQxufDx7ZEdPhWTLaVbdSDqsGJLZw/OpUeTedi+X8uB
	FMbq49rt0A2X2FT+2gAPq1LjboMseiInfPhYIYmnG25rq9RJXxB3qO8AaTsBXir2aegEhoa7edj
	yNkavTgLPsCzQ4jSl6HTnoKAftPF7/rkHThaOCcsR0o6bR8IKl6EeuYnK7se3gvOjd+ZulZJ7AK
	C8drevef/iXRsZ0a/QNzLnHNXk6Kx30kI1ABPhFN8XmvEQq26e983YNuoMIV4415WNx6WJwEWeu
	Q3BkmDTwIZ0sdILz+zFM29N5xQqQDZ5LCOZEzhx3UAJNFvfWl+oQNyN7eK9AlVCCE09tOQPE=
X-Received: by 2002:a05:620a:a801:b0:949:a385:d30e with SMTP id af79cd13be357-949baa12795mr5926868385a.4.1796028669418;
        Mon, 30 Nov 2026 00:51:09 -0800 (PST)
X-Received: by 2002:a05:620a:a801:b0:949:a385:d30e with SMTP id af79cd13be357-949baa12795mr5926865785a.4.1796028669040;
        Mon, 30 Nov 2026 00:51:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea28f4sm1169902766b.33.2026.11.30.00.51.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:51:08 -0800 (PST)
Message-ID: <43ec8435-8448-428c-8777-e567efdc76ed@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:51:06 +0100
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
Subject: Re: [PATCH v2] iommu/arm-smmu-qcom: Add SM8350 MDSS compatible
To: me@fromdisposition.org, Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
References: <20261127-arm-smmu-qcom-sm8350-mdss-v2-1-dad015f87aa2@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-smmu-qcom-sm8350-mdss-v2-1-dad015f87aa2@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX33xbBtULSRil
 7nA+fK1A7QVRJIGQgqytPyDCGlaaKdpOetvv5CYjOy1rtUhq6T6lnjia0jOos0Wzt5r5l7JYC/A
 P2L0AQ6FWTdwuPIEd/xucclYFo8FRzc=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d38fe cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=Tt5JBQAfAAAA:8 a=EUspDBNiAAAA:8 a=pJV59muVliDsSGaGYQYA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-ORIG-GUID: 9hVA8iXnWj3DfA3ype08NcN7B1KLNcgf
X-Proofpoint-GUID: 9hVA8iXnWj3DfA3ype08NcN7B1KLNcgf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX8/Wu7Jki0yiE
 QpLElbs33TKTXdM07yR214zWSU6LAZkR7iS/+f+CNyXuQyVIyDWd5nbIhjoceHa5l67sw4Zfe1E
 9qiomCQ+XafwtIF/+/rgtnwEDKLiTEhLPMRmZ1BngTIpde4IIEZWtJ7E2IgqnAiigrrkQfqftJT
 fm55armR5XoYV2XsIX8MAkzEehMPvtN26NuU1pyyPjU5yUPn56RFW4pURsXYKPDG5Jwu38sOes6
 36LyXRKOCfqIa5Rdwr7UgVItMST+3wrHiBS/k+icQcNiEjdEtbjfkPeHRJjVXc1cOqlePJH7dA3
 sVRNuwlRV+maR9X5ju/bKe0B6VPtFZ2WYUEBDrh/AsMwhIgjKlwQMSmDX/uWvqJmZBZq6p/wL/1
 v29d7eUt0Z4mNZsSOAS7mJ59H6iUgZ670iBPa52sTR/IWMFolFoUFPFiRKeWilOBvRwcEVR81rn
 jC3yngSbLYIUEFCnyrA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On 11/27/26 4:09 PM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> SM8150, SM8250 and SM8450 MDSS are in the list of identity clients;
> SM8350 looks to have been missed.
> 
> Without it, the framebuffer left by the bootloader takes unhandled
> context faults (SID 0xc20) as soon as arm-smmu probes, and the panel
> shows no picture.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
