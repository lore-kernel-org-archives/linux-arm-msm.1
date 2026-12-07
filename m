Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643220;
	b=YFhzM320txvgpAka1KEV0g7MVeqkYaWBbCrgj/mszRbiEwscHWRoSiFYnx7t734Ib3oN
	 GSh4mD751bh+0m4uJixKltHRbBd1WRhYUi1PSWx1T5vSYoFnVjxy1JG7/ucxuwzh3KN6Y
	 JyjwW51OnKzfBYon32CaMfcB1sZO58XCMnMJSPZuEERg8FJZLdffYOEbPKX1B5q3zV3Vf
	 vROgCQUIzi/PfMZEinMm0ZVByKZzoZDOk0XTm9cQQlmiQ7E8M/5WImq7i2hpjU6R8xnoD
	 OjPhA6MYBVGan4KnklAE1xSW+1SIAs//RfxAd0pyIb7vlZzRGHkQOsIuNknej0l7Huw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643220;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aGIxWuqdeM55Wf0XhHxMgd58qxsH2WSyBJCTi0f1vZs=;
	b=RchM4ctSpLSHyMEa9362FU32/vNYbDCYbeUoqE1gjmw0N/FVxmpY0FWfK+7JTLr/SbYN
	 xgUGFTQD8mVL2CU0Z2WmeqD8Sbp8j+Ask4rDSbz5HOdVyqZmGbvX7Lqnlnctn79auT9Vb
	 JJ8QRVFhW8pU0j6OR0nSpist+rzunTZQVeGCmTqLwWU6uDyC5wRKc8Q6nUd5NWhuGrh5x
	 vUB22GMCcMhD+v2nDc9s/KVd335NvK/4l00HceFCUWL6XEIOTrPlTdgPWpbfR2qebimY0
	 gI1/AENLsC5OLBWUC/BpBPiU/MeCxwNdfjIH2wvdYGuExxm9q2Mb0UMdMUet+DPb71g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eNvruQNn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gwcc1hXo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB51606A333
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 11:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB51606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eNvruQNn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gwcc1hXo
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7ArhK03839617
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 11:33:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aGIxWuqdeM55Wf0XhHxMgd58qxsH2WSyBJCTi0f1vZs=; b=eNvruQNn8fJqOVkA
	3S1KPT9ZiliqWnX7IUXwTXi9IkbwPI2ku1vXtDqFz09foEpeg5jLNtKM0CdK92h9
	1/BBVqA3+JU8cF9IE3NUYndqZ2/ZUv6uqEkLRv8mmiT5R1GBi0MkMx2fc00uE+Tt
	ZPR/T/gvu++io62BR+0Mb0PP0+t+dS9btW27FyFiWLmfYlAQ4sh4mBoMCKSCDFJL
	/29lu+pZ7wdl8j7E5Od4DVSkfBdp8vD1M6n8z1RLuyastFDtD1DjJ93GrL9jKAjV
	AbNPrm4all+3/k9HwLDAF1RKo6a6+mlB3nCHKGtB4juR+YFJR5TOy0/Ny1myuArt
	BLfJDA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew84gm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 11:33:39 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-943fffbc5dbso53619085a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 03:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643218; x=1797248018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aGIxWuqdeM55Wf0XhHxMgd58qxsH2WSyBJCTi0f1vZs=;
        b=gwcc1hXoLQl7VDIn5/ORUiKTX2xIR0W9OBqiSgkt/Zo2RVV13n9KCIu/ed5fzsgTKL
         Ajqmjkxats34loDDuZorBrH1XeJshf9PaeFhnrv9zxLzwugj9Ypww16LbVO4LC2oaRfA
         qQFkOgEIzII0+5l3dQTK0+ed8A2EaYLlhT93pdWIemGxV4agcnnYQdPUdvFcAggPIf79
         kJu718dvQ1IE+GVLMmEeoHHGugGqBoJhNxnhEJCJ21KrNRMK6cltPFFthWnPXLjS0ZjK
         GgRtqZFcsxr9oP0SoXy5ozlGsw1f0HhSHpqMO1yWiIAxdp6DzdPLYZGQlficeLmaM3AF
         AWkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643218; x=1797248018;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aGIxWuqdeM55Wf0XhHxMgd58qxsH2WSyBJCTi0f1vZs=;
        b=ISmOzQqZX3vCWdGY4d5Vd0lx7v9nNGUCEmE/lF2Fo8Yd1IDj/NunM4i0dzwWoCn3M/
         HKsQWo2rzjaZ7DYiMzjIalWWZG+ni178WRJumJgPMP3PaWtTiUI1jGVZDjA9Xmt6IM9N
         SCn2utNljsEWN1icTFeVox61Z+yE9BlaQjw6l5Mcjb9cjJsY928oi/HeXdxnewYiGyvt
         LvMo9uYrN61a7Xb528UHbQRCaNu3V2ClWAaa9c32WhmSCo6JVkSJaMSQ0V8fQfZDx2+D
         znGdRGYs0M0BkG5bhw9lZTnkopI1K+AreySwSY4HOFrwcWo7kFKIvB3Iks0OuHHFuUH+
         WcLQ==
X-Forwarded-Encrypted: i=1; AL+hErFriOG27PPGewDEqW8C/FkZpgHidchX3IOCp+lNonkVSHLfeNnkAhc4jlt/ctfCnSsO36eEmkQf/ZfqBKMs@vger.kernel.org
X-Gm-Message-State: APuU4Z+q3K+xpebluZSdq9gNvYuQPbFsWc2RJBGufMz8iNGc9GQEEQ3R
	bkWWx970p55IjVNp8sxPieVVQTXrrHYmkVcsino0oeC79zyy3QdIo7TnOt6CGo89kO6c9VZE2v5
	U65MWZRDSp1lGDNWXBu2y7EGc9Ki2WsnStYw6Lb6pV7qyQsuFVKtxEqZ47XjCPD6pwevaUa0B8R
	R1
X-Gm-Gg: AZFdTZfbA4nntRUgrLo/oNDlH+NvOLNMp+oSmNr7pqIpVVDi20YP/Ml4uZtZYokt0oR
	2VlOfn8R+pKI2ctjwytbmsh1JOrSfyM+b+cShOsO72RR2eSDejlfvFzKDQjr4p2YqJWOUnvZUc1
	Jje912gnwiQXr49UCwrNe3o69dRoX37HlgY6waw3/y2z82v9uKS4j5P2afh8e5cNdHqb5QHXIyt
	azRVrzVyZmcsfe26K6NdTk8mJA6CZsHZkKaXIbgI2Y3gAU9tK6tVASYXR0pT3SdSYc1NJCu3axq
	n96eYGf6FkCGTgGCJZddBo4uTrQHPUZzHkvhaSv1grUXBkg0www2uwf/3JWBTIxQDawu5FlEdQy
	yDaDHr++91IrYbYQ26EcgLdFcoKyc6KySkJRoDNcUIhKl6atSp03KxEMOdZtwnT6tAdUpeA==
X-Received: by 2002:a05:620a:1207:b0:949:7642:6de7 with SMTP id af79cd13be357-94a8e256de7mr1242454385a.2.1796643218050;
        Mon, 07 Dec 2026 03:33:38 -0800 (PST)
X-Received: by 2002:a05:620a:1207:b0:949:7642:6de7 with SMTP id af79cd13be357-94a8e256de7mr1242451085a.2.1796643217575;
        Mon, 07 Dec 2026 03:33:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00d2b2sm3215434a12.35.2026.12.07.03.33.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:33:36 -0800 (PST)
Message-ID: <b3a4293f-6591-4f6a-af66-86c4aedc3982@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:33:34 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: describe SCM download mode
 register
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Lee Jones <lee@kernel.org>, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, devicetree@vger.kernel.org
References: <20261207085040.152124-1-val@packett.cool>
 <20261207085040.152124-2-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207085040.152124-2-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX3jD32Bi29Vd3
 2+2eIxk046BJnEN+cHvhpETCH45GcVWF0NnGDsLInazVmcq5cJTSe7NI3IzUCuTX8Q17Yj+b+8e
 a1hxzxQiGKta/9Rd7emQZebUIz/2zTRHyzMs47O9fjn8C6iJqCffwudqNWo3dQnWheMtFd/6aCl
 MMx5lEXssrLmV2xS41egMGZj280iwcVVPZJfWN91wNXviADA2++y2e5PJ1hIF/COmaQe9rRVnIG
 GJwTicMC/FQfnE9BMNsm/qwXeDbZcNCgQMmnke0att9TL1ujHVrZNIm79ibOXNYOelKg6LkBJX2
 ldCPKHO0fgJpylRwWSxXbCzhIrFE7Bahn/ExcRzhHqI4+u2kIIbLFAeZe5fyBUdYC8uAYGZMBID
 FqH/3s3NrHQTdjIOV79GrSeqD6GJJUrhVSM4cmlCH7EZQwuYFU+6zWVfA9NQ1O7kYfS597/WOPt
 4+u6450v5ebXiZRpfSg==
X-Proofpoint-ORIG-GUID: a9wWSxhQIRPzBpL3jRSURcLf0pqs1tu7
X-Proofpoint-GUID: a9wWSxhQIRPzBpL3jRSURcLf0pqs1tu7
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b169993 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Ndna4s4E9l7qq7QC7AYA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX29kMjMkNaHKm
 MQUsrnM2x6j6qYA5MXq5xzq6GPKKkULSMhwPlAZTORrkU4qWhIf8ERC1ngmYnfeclFzLTAJnzHE
 oeRkhN7GWssoUcW2YorqqJGwvd1Bn8g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070035

On 12/7/26 9:50 AM, Val Packett wrote:
> The SC8180X SCM node did not describe the TCSR download-mode register.
> Without it, the SCM driver falls back to a firmware call and the
> mode cookie may remain set across a warm reset.
> 
> Describe the TCSR window and point qcom,dload-mode at offset 0x13000,
> matching the layout used by the similar SM8150 SoC since commit
> ab6a07a8de6f ("arm64: dts: qcom: sm8150: describe download mode register").
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---
> 
> I never had the reboot-to-crashdump issue on Surface Pro X so I might just
> be cargo-culting things here but this seems potentially more correct and
> doesn't harm anything (remoteprocs work etc.)

This is usually disabled for unfused devices (although OEMs are free
to enable it if they so desire, I think..) - you'd need to add
qcom_scm.download_mode=full to your cmdline to allow that provided
your device allows it

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
