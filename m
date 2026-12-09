Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828465;
	b=dDdsNb7nPO6aWlltO82vpOsNu2YMDI434U1DwDgcaXxB3HxAwPj1ZZBBuLwI7AGRWnds
	 /nnhiqPd/nMkUF1GP10vflxdAe8MqQQw+fbzhqC8FSq2Au/z6K5yLZk03RLkcii2tKNAx
	 gFPVp/JNPMJ2QPl4KQs7629wfBZCU/s+4p/njt1e6cvwgNbAa1oj+3HGwClBHRDRw8Qof
	 PVT4lh8CIt52Ul9mZKMxuvIcuXgXZIYOakndhCc6Oa9H0nkZ1YNi0xj772IS6p4WSk2rk
	 Ky5J8/kEKvhNP3ui7AbRuZWec3xi51bhQGzXFr2khIOO5ezkoKD6yRIpUePkHB/JJIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828465;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b7+iv9vR1MNUo0z1CUcegXu4ilsZvGEsoFZeVE0/6I0=;
	b=SwxhATw0k0eqet+4HgWJ0MnwF6dnRB1lH6W0Igk68G39/KuvztEBmY0tVSlzLuTiqI1T
	 /z+Fc0s6dCPU3+DLY4UPxxDGtrqgoqGrKPWw568tmeWH4U7DzvJWPJLFdT57jhwFD2Ln9
	 d55OXWWn/qyZaRYvF+RUYxuA/EJZrCroA4jNlY1aTdxL/VMlssvgfElWLcC6HIQq0fXpE
	 NX/uvOy2T/XtVXnJmwtnkgKaz4pE4+flFGKBDm8qXtEJMSg9KrsCXq6SPdAlsP4tHZWV+
	 rDN1dgTs8tP0rGX2/YDp8vVPnirFGSRk9hTy7b2WXv4bku/rIrv+OXrWoKQQIn7GOEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C5i8LTqW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TI0CdW00;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E7A606A335
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 15:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E7A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C5i8LTqW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TI0CdW00
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EdsZM1658547
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 15:01:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b7+iv9vR1MNUo0z1CUcegXu4ilsZvGEsoFZeVE0/6I0=; b=C5i8LTqWRwWbrSrI
	3Jtkbqw74iF+cGXrCNt+ht9lhWT/mchegMWcf2lhd2g7dajAcOvrtxSgrE/eQQ/P
	B9gEqn0DlcTcrL2ghrVbVHYaeVA0HQw/V86lqxeu7dC6Ps8LplelzsaE7h3E125W
	POQNaGVKY6g0+Bkza6MXWT5OdyKXMVpmgygLX6xlJ+AM0amqOkmNUCKAxZbqu822
	fEoQz/Yb0B/9zWFBFUJEozqqkz4efvPiK6swR/iEvoToWqEMU4haAgk9j4e58VCW
	aUb/IJuU3XUEIWP07IoSqumPuJNJY4sWXK3cigtCL9BJrano7pgxjGuWx1qVG2LC
	VpA10w==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv834c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 15:01:03 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f04d6b4736so36212e0c.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828462; x=1797433262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b7+iv9vR1MNUo0z1CUcegXu4ilsZvGEsoFZeVE0/6I0=;
        b=TI0CdW00sHHO77bNyOV1qPT8uCV6wVWo1kMvc5LzcfglMmaAtk+B1FmRiu5iQKpVhc
         mcGFgm4Lnr75GquEX5JIv9oxcNd1du7X3Yp4bLzlB19Jst1oVXjg6BcroSeFLIuENy3V
         1Gt4wAHVzRhqq0Pci0AeALqu9/+bkZRHr1p833/vLTcntX6p8vRKnnX1i5lxvFyLqZtO
         VkQ6uEMIFXI1fu2h0XcFuroLXHgr8kMZoLJzdh41eqGILgZ4KXgQbsS5vOXuzNwa/C5o
         t5njem9CBuPj80F6hKzsCbSjfuGcejM82dvW6b9UmGzJjWYJfPeENSFGMBJMZWXlA8sL
         6XIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828462; x=1797433262;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b7+iv9vR1MNUo0z1CUcegXu4ilsZvGEsoFZeVE0/6I0=;
        b=jM9Il+Exky0fPk17tWkP6PguwI3kyTOr4BClsklxOhSkGHrMuF/2mOySOmrXC1Cqip
         EaZcf4gzO0FC/lHdqegLrRjJAtJsLBqZYFEVADSjnxbTaQTURQYdGGfpsQEBFPe0RLE+
         JthmbvysnVY/8YMV90/HYFRebObdKW23zHurp0Sut0OTCuTDWgjbvl3xCjRYN/EEv0sZ
         lIwvTmbpCEa4xnvGVQ6SnuRS93vDPJHkyrynukKBHSA6JYrlwuaIGUHvqLg2BT4mIpOt
         eLcJU6n7DSu7UYLY18JjL/v/ndS23qS3CE1Wel5OyZXGxwH7aAMjhFiunTqiGN0quJjs
         CDmg==
X-Forwarded-Encrypted: i=1; AL+hErG2hINjkYe2vmMlvQ1kBeIfPl+kLpzb1QKY0HAh92svtlnoKCqe/h9UIV4OYZfrozaZU2ZOkqTjOVCFXU+z@vger.kernel.org
X-Gm-Message-State: AB4q+uFQOiT6NkYqvwTXMcO2Vej/jx6asZiS2+EDzC0DA65wdlMa01oM
	/t9rDqi8zCk2w/L8Jp5vtZ/77INQ0zVlMn7ZDTNwkDZVuq2rDf3eE70uysIN0tfUyylUvvUKcE4
	aIDIvtwDA2soO6Mm8ZKmP0I6IQ3Hyw1r5gLEN4olz4kf7gV0STyhzuVcjGvBlGxurOTECc1sm70
	pk
X-Gm-Gg: AZFdTZdCOBPRf3vgXV8pKWn8YuU8Q6IYDzYtyv4tZLYtFqWsmTqTbeF/L3lKs/EuOH3
	tjqEC882Ozh3D8m9FBluGeMh7s9BzUvDggLdzzKDwFwbULx+7b+hiEStyQnyjoNsjAltXrOQBPl
	UUy6lugVAl40+kamO2tVtXPy4Lt8Z2BqrPROEEpDsmSgO0ye4up/Z+CRBGulyGlmkYO1zea3Cl9
	hdHRhs8fYTSE0zmBg5GXACRQbLzq99zefYaYvUoL41b5WvdgtNeS9iYSy3Pw3gPTlvMlyDjr0xD
	LX+wVpYTqjM4L0+JnaLWUKvYy1iAx1o0xmtecsOUtdq7gi3M8NQooJvXrn5Z/Gq6/hXZ0tA5AxG
	emISnCNVVYHipjQjXySmNSd4iQBgLG6lkD9BLLb/MCe3uzOoU4m4MQWz60TfMJtWFe2PfHw==
X-Received: by 2002:a05:6122:35ca:b0:5f0:47a5:5b02 with SMTP id 71dfb90a1353d-5f05668378cmr819245e0c.4.1796828462264;
        Wed, 09 Dec 2026 07:01:02 -0800 (PST)
X-Received: by 2002:a05:6122:35ca:b0:5f0:47a5:5b02 with SMTP id 71dfb90a1353d-5f05668378cmr818988e0c.4.1796828459855;
        Wed, 09 Dec 2026 07:00:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c10ad5sm86962066b.51.2026.12.09.07.00.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 07:00:59 -0800 (PST)
Message-ID: <6af1fb8f-af45-49d9-b136-4e4d76fcc9d9@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 16:00:56 +0100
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
Subject: Re: [PATCH v8 1/8] i2c: qcom-cci: Free the interrupt before disabling
 the clocks on probe error
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
 <20261209-cci-imp-v8-1-4f8457a4e6d3@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-cci-imp-v8-1-4f8457a4e6d3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXyT2rHGsewk46
 VaMzhz1YpK9rF/XjHNfklXeFbPwOrwCdfxo8UtOzog/Sb3PbpIcAbRyYMxZWEUHUg6WYRDw9Nbi
 JTd8dRW06fu8fVoWEgxbOoPiuA892ZI=
X-Proofpoint-ORIG-GUID: vx7lFASO2gQYpAcl4f-GTrDIRwQ0NIct
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b196d2f cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=8OAt1NAXr28wZ5iNr0kA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: vx7lFASO2gQYpAcl4f-GTrDIRwQ0NIct
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXwlsGXCetZYti
 q0xKART2GSRs4B4g79VfikplSA89c+nwb+D8NV9PuBMZ7WnDB1PtoWp+vYom2r+skQggeo1DcQG
 Y1Tq5mqCPpzSwNln9Hkoo7F4bxspMFchXp1U7usqjlcpHFauAAJnRB5uahe/XbPLuK8bSb90qea
 Du4ho+v4hc1VqK+ZMNO61dOFX7X6qnO3dTlyRXtaxNSMgy18FO0dA6bynG8stXpmRzhEXdVWhwX
 9jeHSjTNSnN++t9DtrKdPzUt9VeHzhxGRJHsiLk4JjH160vwRwyiIwe6Kt3pssrQoWmD9yvhSFs
 0RHGXpRu2MPQc1uSyc5X4IVTTmrEYswNPv47P2oaqmEAvg1UwzYidXuSTM6t4uk1DlZP4F6KbU+
 GpiQKnTEvCAH2hnIErTnUqvYYkxwNOcDSlHhAUF+YL/1QM0V28O9Sf7mNwABCIt9uBEOU5BgoPs
 iQGttUaDVJLxnlLuSlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

On 12/9/26 3:53 PM, Loic Poulain wrote:
> Once devm_request_irq() has succeeded, cci_isr() can run until devres
> releases the interrupt, which only happens after cci_probe() has
> returned. The error unwind disables the CCI clocks before that, so an
> interrupt landing in that window makes the handler access unclocked
> registers.
> 
> Release the interrupt in the unwind, before the clocks are disabled.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
