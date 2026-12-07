Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640261;
	b=kAGGoRa1Kpw/s7HFsvK4DVy2pspipC1xOtiCFnjy1BNAAKMUcfPFj8lsY7h5x6N0UAt0
	 PVC8PVHxy9ygyfWp61aiiJXl/7tpaf4yq/m0SlMwIWXd8GHGbfwTaP9a0YMbIIa5vSymg
	 KMyuWo1tPqvtWmfV/xWdqIvnci9W1PXqTTfo/EZ2YL/l9wBajf15MhD2QQmdeQ0k3ADwW
	 9RT7ScCAIyetboAj1cJ5vylXrieU4I5CpxmZCMIfnEvStj5odREbQWseE7zJ9PALdHoaZ
	 oOMEz9ae5d0fZSbjDTeGnqRf03tZWmZ4Q+abbWYMMstlEUXYwEw15+PXwE1RJrTGaog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PDRZab5zPP/aw/zjNFaLCQzgLdqaLYmDHBggtpFk6RQ=;
	b=Yutvd7mUX4dlm1KoghNLaWjhBRxPxPYaaq6hGr16rgkRMYApJmRI11uDHg3yAnbOvCby
	 wc9f2aTp9DeKoPIUBqhmyuvDSTg06XM7aa/N3UZaqk6w0E2JmT8TDuuHUrCqMJA/7V3vU
	 lTxmb53og9eG7sti4tvpHfVcP4Xqz6lKU2vD+BwPJaPvoF4suZ1OckLYyRhsrlQcM6GFt
	 MPELDgBUcYCBeLfw0uGniROvGIT97asNr1zp0iK0pADayH7ZZMy4bb/QThv0yXC/nc5XW
	 gaecP765XArGHi8KclU+gPmjZxIKvrvfrfkM/yELrKThwY7G4Xr8/N2gstMJG/ekG5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aC0bJL9d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vf3nRH8c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 227D6606A321
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 227D6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aC0bJL9d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vf3nRH8c
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR79R840441
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:44:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PDRZab5zPP/aw/zjNFaLCQzgLdqaLYmDHBggtpFk6RQ=; b=aC0bJL9d+EvL5mj9
	3wALnAWcKEPASMiRamSvpeagEgs9jsao2GWe53vPJKdwODxsxbo8WM6nv3X4AZ70
	WxaaM/18JXrfQQFcA1cGcYM+A0PlEAHP3KZ6Dg8tABDkIdol9vMGvcllYRBweUjP
	SHEMr5zdNJ9Pay5XfS1siP1ddtloyJ9dA2KVnRcmeIrYJjXmaZdiFvKKYmo3O8j+
	qkZXk/F1hclaEjecDLrfFDLqyyCVLcQYk/GdRvmb59b2neaEZoTk88VzB3UPZu/8
	/nZEZ3KIy8uh2O1EDAKwp8KTtSH/O2ImlCSwaaUgrH18+eGaHunefyICbqTT3TjI
	rOgYGA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9h39w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:44:18 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92110774491so8947896d6.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640258; x=1797245058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDRZab5zPP/aw/zjNFaLCQzgLdqaLYmDHBggtpFk6RQ=;
        b=Vf3nRH8cKMEhnfIb1wJX9xfiF3im9fHF8utTA65dRLqDm3IbruxQeAMQZvcnoo/RMs
         qfYF6wvCcqiioJzBcqUdU2WksFB9KmwJXZA1ZQ+O9seCmP5yrOK0MI9JHIjm86EPdwSS
         RvXqgoe3fQkXWNIvDTvtGcsNvDjnwgCbhVoikklEqpG1nFLdMuxyDWXpa29wGQS1iVEL
         /0flPbWKNr6hvMzwhjDv3EM+LH44y81oREAGeGdzQzGhO8Ip3eGZ8Gq6EEambbazIIy+
         AwOjz6yntR0Pe59daZ1okZzRXuZ+v3osSAoXjMdU+bUZzQFOwOlCmfi/vdcGkLNwgOEP
         9KlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640258; x=1797245058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PDRZab5zPP/aw/zjNFaLCQzgLdqaLYmDHBggtpFk6RQ=;
        b=Mm67jjU1iC8Z1J7TWHbRyFhw4h60VQXo6RW65zDzyeqH2ubuhSERBbbRzWS4uljIAv
         +Xq4wDj4eL4c8lth+UA8+Wb9iV8eKWIORkr0VNfNMpzp96mDJo5aeefokqocOfhurUZO
         mU3OCC3z5URg0Xqw1zQPMTk7unEFLs0twKsBloTFIk55e3M3uIeX+hkxoIUXXu5L08w4
         +4gsuZ3L+UCjbBDuZ8b3aqlDWLxbI012TfUGkTN9J4yqQrcs0SmHNdsirUj5VKU0zs8G
         Rqr8HmVF/Y6yI1i4wHcAm0EOo6lmgEYtdWOnvmGMLbsTkcgWj5E2eads0/0V4OTCwE5y
         xO2Q==
X-Gm-Message-State: AB4q+uERla98N0j8uVixl+ETwCvxnGbMSSV/oMzZVjspW8VTquGN3GIt
	QZjGBq9TnjqVpsUp2PtYihI1rYBq1mw4KAGyfFhtHGnOCMPXLK12Tv3WWXUW7lJUkT4+lShKov0
	U2H9QtNQU5tkZ1HoQc/I5QCphwUQU2cmbT58/+/xxatGpbXHY9qHTtBRA00XtR6Bh9PvC
X-Gm-Gg: AZFdTZfEG+BNylDUu4gt6TVPcByjT+g7gKWSWoW8zqcEnMvBszOP7eskmXdEj1moqga
	HcwJqyzGvyHRBEP/euFt0GZwBU1Jr8WCWZu27X8RhX8cAgvFlmL3usXKD2YtwmYiUxgBgLxim05
	lW7mKmG1xtP40tZ1dkCDRJW5PLrkjvrToD/QIPGrG9JelNjcZzKXUlI5GSbCZtfFXZBWbf5KdfB
	a+NoZcb7G8BJPvXV8jd0Syhn6n5qFGVWZ3McBz0SKJV0N1cqbDbzX2rjbOD1k9DUOSNIowDogY1
	FFROn3pHp+UOWx1v+tsGrlUu2nPKmwwUVdj2U8yRRotPFUjBCT+HrXJKqgX/1i9SMl67o1sOlsu
	pUJ/3Xd8qqx5pTzauP51dWYXlkW9F4cksLZYTOVVAG0ulBe6ShoNzqcwtEmJgd7qaPYUzYw==
X-Received: by 2002:a05:6214:5847:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-921f3fe2586mr98473586d6.5.1796640258316;
        Mon, 07 Dec 2026 02:44:18 -0800 (PST)
X-Received: by 2002:a05:6214:5847:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-921f3fe2586mr98473436d6.5.1796640257909;
        Mon, 07 Dec 2026 02:44:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm413146466b.5.2026.12.07.02.44.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:44:17 -0800 (PST)
Message-ID: <ce35a5c0-e12d-4cbb-8c71-168b0e525477@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:44:13 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: nord: Add ADSP1/2 SMMU mappings
 to EL2 overlay
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
 <20261203-nord_soccp_el2_dt_change-v2-2-93a7dfcae3e0@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-nord_soccp_el2_dt_change-v2-2-93a7dfcae3e0@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX0sVVjQPZoO56
 tqTpgzJCI18fR4Zrf9Ry33Q/1ooyQ5yHueiEUSbnA42l77kzS4sJQYKPe+MzpenhLFHrBYbCjWr
 z839rjra2iU2IyBT4SmYvgWxTGuaoFi0hBfCZDKqy4mOiUC0d0TKmgcblIrxXhCB0l0LgeBGPi1
 w8wxt7iFJjgpvLFjEJ/56YObE3OaR6AYuT09Jf45POitCenhU7hDv1LFmK7hrwaD08wkO6WQeds
 A5HGjk8Bmq3BPfvkHGn6WQuXZyxPgna/fZAAjDFrTBKls7pE8J/voa52se+XXadeY0DMbBHTvmB
 8XcMIKB+1nt5nDxPV8SNCHj3bVnKhYQLT5qM02aceF9D1Marky4/QdoHLPIeq3fC3+uZo5ARfhd
 l0Ks4Q6sfmD7E4kFYXA1FnUJ4T1p2qWe9c9+O+w7Og9xTC9vZa1lyhlHfuSI+6qeU0/YJbDq/yL
 ySXk8AmPnvmNcuk+ocA==
X-Proofpoint-ORIG-GUID: b5mF_sFVsYeS1QZyfkcQsNfA1Dl2bF4v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX114Kb9VTmI6Z
 x+ZSp99QiTFT+DU6cIpRzh4ljT16fzcLB9zkCAxRTdf3+RnYqKQ7XHguxjLa5OX3F8zJW//YPBo
 5wXQtRfWZ/YmRn5u0WQ/XikG19M7Pn0=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b168e02 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=3sJBi7i2N7GZoAgoC_EA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: b5mF_sFVsYeS1QZyfkcQsNfA1Dl2bF4v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

On 12/3/26 3:53 PM, Anurag Pateriya wrote:
> ADSP1 and ADSP2 remoteproc nodes are now enabled on Nord boards. When
> Linux boots at EL2 without the hypervisor, it owns the SMMU and has to
> describe the firmware streams of these remote processors as well, just
> like the ADSP, CDSPs and SoCCP already covered by the overlay.
> 
> Add the iommus for ADSP1 (SID 0x0a08) and ADSP2 (SID 0x0a30) on
> apps_smmu_0.
> 
> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> ---

Why is patch 2 a fix to patch 1???

Konrad
