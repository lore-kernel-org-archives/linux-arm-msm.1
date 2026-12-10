Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917070;
	b=Z6fBdqygf8VtNJJfgnOMAr71ug85URMepv42cC0YEcCYO7ZXRTEO9K0+Qz5Wb4C7BjeI
	 J2mXJEE0FKYRJBHMJm17y2mtmA5Of+uQfX5oX4r9qaU4Bqj1ooKNkOKil/x6jZ1LRiNgl
	 1cam7L82ZVXpeb1t5aoX9fkVbWiHTeirzbl0zyFHBJVSgksYcddEFXMm4cuEa/MJd0ofg
	 6FBx6aFpg/N5ynzDEqQoCA0e0YXov/yIyaIMOEGdEYCxGbNKUcDppvxYODl38tQ6sWX+k
	 /UHdjOi2Lsb3SuvUa7vSu1PzR5TVzOfamrNM1+v6wh4REQP4SJ8boFJD3SdaG42hu/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nphRptXiMAY/CoU2LVmfX1gHH+bH5hbbpQ7yTlMxv04=;
	b=v4RpWszETRspbvnlcH+9SMNZLEO7nzN+lJ/+H1XpUY4geG7kDS+QpQ97f25clIQS3uQs
	 3SwMm4vT0u4jF2swbNQh0fjT6RZzoeeVT+lN6AF0efXEpaXpJaP2W8/71f4qJj9EvLdqa
	 xlhy4dX2OGYlFwQ2UyX8on1ghbTPBuYUP6xnCGEzP6Pbn/00IVqAwubEcOMMqx+TIEEY7
	 +kN9UaqqUSL2QkREzgYt4IOhdtwNLCrAbVzryL8FspufvrGi1qgAByIvVvUSXvykLWMLu
	 En3QmfZS9RBncIonHdnSsHe7go617ItSCjj2hA5rg5B3s6h5liY4/D8A4Rz3P96VjSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nna25535;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N8xGYq3G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9BA8606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9BA8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nna25535;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N8xGYq3G
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUdpK2509800
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:37:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nphRptXiMAY/CoU2LVmfX1gHH+bH5hbbpQ7yTlMxv04=; b=Nna25535+YHPYcTS
	94q04qYulOfCDbAFs+ayqQIij/LRg+MJAGbsf8mQKtP4ZsfvgIDNkt7QGBWDWtRF
	OQumEyKhOrDSieZehk+p6VXcERdtVEjjx5g1CA4z6Fqw6wSI8f03f4bv5T9wROwE
	mwoKirRYNAlEYCFJJHz8u1rQ1vfOb/debCRY6eL272NlrwuR2wWv5mSfgp0TetMf
	JnzD+VANXezrej+ZI4LGTd3jAWYHfGwKdDWnkiduCxgSJFk3MRf+CFZhxgAnkB8n
	NzEwqm1k0HhtO+HhT3QK1dlhE4WNWkwDyBdFLBImyF1lzWZLpTIw/wMBkzOIqbFn
	jK9nig==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1eghrw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:37:48 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-73a1cf1638fso63013137.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796917068; x=1797521868; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nphRptXiMAY/CoU2LVmfX1gHH+bH5hbbpQ7yTlMxv04=;
        b=N8xGYq3GwqRF/Oq7TurSsRB/jumlNoi5ZquSSuQMuTNNMEMJh5UEUu4zgnzGiZgGwh
         d+2UHJ8qvvs8Q3uzy4OkCvF8zbBdhXDyBjNBGRMwEoOcGzFLFGOcjXMmYUITYLi5DKjF
         09EUqKc34xkUJ9HqdIXz1HmfNQ21/UemUA7x1c3VeM+6bgHC0sZx/Ss4Uua2Ejgit831
         BHlHmfxp08jdONXPaI8fywEcvTqH8JVhqWaOnXY/Zr/GeG1orUjg3U+kka3kWO/Bjpy/
         KXbnby6AWsgk2HBCEUc557rCD9loUNEX2BJzVEbRSEs04mnvOJqZExXi5nzlDa8YbxaA
         AhjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917068; x=1797521868;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nphRptXiMAY/CoU2LVmfX1gHH+bH5hbbpQ7yTlMxv04=;
        b=NUdQzgUiRg7cdjWH/a9gStZUA+nr7sn+4Y+eqtaC7AawErv6CVNVmesXNB+hhtgQES
         lKWq/7UnOIrX96IKVdnhApJFc8SYWQnlk6ObFJaSgQta65vgRp+tZWBkxHmYUOC4QAEV
         E5+YcqvpM9KrjBG25EOEntXpTN611b3VtYx2p98PHvDInfqGU8W+NqQj8zwfKEyJ2f7k
         ANk/Gfu0xr2PuIdYQSbSIevPMM1JYk5grGfFe+qvxS6Sx3iyqhfSpzBgzX5E9dBVfdRE
         QxGn9OTmFTj9Z6bqxdu3uSBQpZpAd/UJKM/zHWyOe+5ymodSIIcla2MhiQ9ve0RZFgTO
         ntwQ==
X-Gm-Message-State: AB4q+uFgFoC3HN5MHc5+M9yAvZGd/4w6YIkhpvejx/2pP6+jBHKm+26o
	FPBhNoCVJ0Pn7ujTb6xlbluq42w044R9z1K+idtnkNg2n6MdKmpD/VMxx6DtoPWLwYJF81X/MAK
	t+sDS8hsmFaOiAy+RsO9R+jCyPb00KjVL4WhlKqCBNUazOpBESVbs0J0wuRszNHwg5mfg
X-Gm-Gg: AZFdTZcMK/dLRBZ1cSUlzSd8W+289OokM+Ai+ckF5DaWkv0txIubGxAfesE2dY2nO45
	N89lkHYVrPthSsyNVmJ4h6jM4AjK80IVg4jrLe+W+DIJBUruRepJku4GEsD8/NZLW/0lVr7E/DD
	nJM/PG3V/4HGxJ5X4U5ljolgymPkeC2s1Ull31OMPBS3eLQu0FHhkUUNvPlnHhTS9hJgv64fLh8
	YMnzKe0vZEtUYejOYzaNj+7xps+6w5PxVXRR0Uw2mK58HTddEpjwg1906ejl9yGDEU/N+UAoEtu
	YWV7VLfdJdsnEjbBe3+ln0yzp+WQSFgMq4pxH/YkZX69CZ6RF49rvgnGEsDdyWaHHDLAiCRolgG
	vOhLKYE/rviVhVwQxpZnH9bNJylX5G6IsRvGZcphsTHnzMO/pqAe3D89KoGNKHPbmGRF1blU=
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr3585031137.0.1796917068065;
        Thu, 10 Dec 2026 07:37:48 -0800 (PST)
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr3585011137.0.1796917067545;
        Thu, 10 Dec 2026 07:37:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798321bsm204011666b.2.2026.12.10.07.37.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:37:46 -0800 (PST)
Message-ID: <f7e3f923-1ae2-4976-a825-8e57960b072d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:37:44 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sdm845: DP output must have
 sound-dai-cells property
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
References: <20261209-sdm845-sound-dai-cells-v1-1-10b05e531979@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-sdm845-sound-dai-cells-v1-1-10b05e531979@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1ac74c cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mEtLixGp2UKio7_-EUUA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX5refqMEPs4wS
 mO3pF/69iLr5SiMI8MFLsFW5vOBAmGB2TRz6wmRv7doaY+8vSfMBUmYfs0gX3UP+L//P19IlsEf
 md1EU96S2lYIDDNzYUc8S6IJAwpfZN8=
X-Proofpoint-ORIG-GUID: KGUSPDJlOP2iuFy-G26MqcetUJLxD9Xt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX/8JdJxE6kqbk
 ObMlOezdVvq8yymwzGKL/+qLcOmM/0uWWUbRRE+Df/ziY0o9g9k+hyJcnzUPSb3DbmBdvddHlZ2
 ju2634bqxE2g3W4uZR0laKQPtctBUh1cWhlxA7gZcqf2eu1E2P6PbpXWmiySxjXVm3QgDZkwL1K
 PmG+wXBU0ym34fb+vNBs+JcBgopILP9k2HqchyHwXwbkM2YePLUOQUi0LKzWwrCojomorxL4pEA
 87GYn6epU+ba6nAIfUmrNNkT9qJmHu0/Xa0ajYw58MT56Sb6BOM6jxMJbH8gi50Tl263APH25ui
 WKINEPoxAd6Lg8WRJNuuPz5pybGSv+h2LKw4OI2a2pVLksKIz6KRDeB6dC41bH3DeTCMa+Ncqcf
 RKIncDxPuAMRbBS+hMTqHqWGyjkJUEBm6CaFOXlIC8Hmh9naOjcSWqrsrqrCYAz6ytp7kM7oflg
 VZ6/TN7AdouSTUDNB0g==
X-Proofpoint-GUID: KGUSPDJlOP2iuFy-G26MqcetUJLxD9Xt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100062

On 12/9/26 10:40 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> As documentation says, every DP output (excluding eDP) has audio output,
> thus must have #sound-dai-cells property
> 
> Cc: stable@vger.kernel.org
> Fixes: eaac4e55a6f4 ("arm64: dts: qcom: sdm845: add displayport node")
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

The commit title would preferably state the imperative action and
not the reason

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
