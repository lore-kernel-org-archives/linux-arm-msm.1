Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813433;
	b=Uyyy5PHGk7FYPrp+uEE4ndH6ChRuK3+dYzBzweIPqnt/BwJrm/pz39tKp87YpJhSt4dK
	 dN2yJkXyBaMIZCxCmDh/0P7kAGxYVj8/HDPoDnpWa1+s3G5h9lT9okJYBqIsw6OpJowJJ
	 yX0pkLwuffj2sEpPjCxqT/OXV/KfdJ5QOLVpyZdDSR022sVTcNvBuGjlT1mWgHJ3xEE7U
	 e5bnrAfV3rUftGX1615YZozxtyGYmVl8KMxvsyBUQe4M8KX7q1yk5xNIGDG9FfwdftFZG
	 BZ9QOyTo53BwtxJV/7dpqlL9YKaFoxmvdMvILe5zTUoYz42OMb1xYg0BxmFRNfpRW2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813433;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9ltzj9JgYXLGFWm6/5Zo1G0bIMb+V/3cN6bDOxktkvY=;
	b=k4VKZB3Luz1lel6+RIWNKT4KR0wt4Y/Q/V8uGLBiuOQEBlYot8MeCBQFxC1PgtgYnbaU
	 t55/L+w6GlNl/qeJRMKmcSl7XMMlaXZRw0JgtEx7yqdd8JqqAPJOH8mar77YEVBoEKd7i
	 UPE32SfBoDsBJ6r66klj65tEkvB9R/Yc0iLmx/Q1zrq7pGf3UBB2wZ2hky6t3Vlz+8Am+
	 I2W2vZl520SDaiOPEoWhcLPQeyG+6j84dtcXMd5cyHe/SvKw1/xo4cEYfAJLEATyLtIEH
	 Nk00i4n4pHxNIX4lCPlx/JZTeeCY9MR2M6mtYqq7XJntRpE/Y0lyUsd7jSKVDcXlDzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BJwO2TYV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3d2cQ+u;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85AF606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D85AF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BJwO2TYV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3d2cQ+u
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASWps1407152
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 10:50:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9ltzj9JgYXLGFWm6/5Zo1G0bIMb+V/3cN6bDOxktkvY=; b=BJwO2TYV+M0mO/5D
	c/pNc5rqPzC2YpNu51LZHd6jR/wguU/UIXR5/BQypAwj3b7GSX5TymrHDYeY2/+D
	bpQKcXpsoeoc46mLvY29qYh20flVUV1eIzYwYZCwEdPsdfoRSzxA15S6zjTo/veR
	LLx9uJfiCfxEwVhKdgi/5JZ+dyeaD20BX9SYhyqsenLwV3QcuOFvITjgVEoDUChu
	kp0tyWRfPLcaGIUVdkQJcx4OR5yE1ptbhpfkhfz9VB3dx9PnHrKyfTzVMYYE+CJz
	gliFG+bqNWvJi3YXYpUXcO4xxGgApCeyL1z6X0sbfQ26QFnUpImsDbCaXmGj91M9
	/B+bcA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresb1ff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:50:32 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dc507006bso1851851cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796813431; x=1797418231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ltzj9JgYXLGFWm6/5Zo1G0bIMb+V/3cN6bDOxktkvY=;
        b=X3d2cQ+u8BcB4rA0S1vLU4akTsWtDdkfTYIJjSxzydiA9aC8kT3FxxISHgdPDaf/aA
         GN3Vk3Dh8ilXeRk9zKVfD2SMmkMktlbOzz0nO8iEUWuo29KVVWe5Ae3nkhMjzy3H0dPg
         1nC/8204w/cciJHlmxnL+G3+jBTnyGBHCwJW1tGX4dMktd16O2IN+b9AOtSRSOGMGi3c
         qp5MWvGf9L2BdJ9H6TVhh8zrsZW4N4pu++gibwfB+q97TQnKWHMNafVDumms32l+WUhi
         16S8mratCiS3uAUeuAjgyoHDwVoYgJaxiXxO7oVa9wlsXWgZS3h8LseLUtqzXuwcDCsW
         hU0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813431; x=1797418231;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ltzj9JgYXLGFWm6/5Zo1G0bIMb+V/3cN6bDOxktkvY=;
        b=ry7BTv4aCUIdqjIR6ixLiMt9FhxKrCXB6z+0UErs/hPt4/R3tpfUqwPV+qoVshuT+E
         ka3an5j7OZ/+VeOSiWdBLnSZIqPNUDJi0ky+FQvNIwZbxe/NKmrbH4HlkE6Wd9y2DBIn
         UeF5WES/lfvrQzVhJUnXwSgcFtu3oPu3ihZ1vt+geecotni5MF1oqQooUxq5nKG0lMi6
         hfmEZyFZZ+416e3J9IGqwyCWCpoeoerOul1aUB6ktLnZsxgx/F3nQdTY5bJt2cDI0dG+
         Cob9W1Xr2Wx2rRE/K8GbWZPFSnOeozxTd5cOy0uw1SEHQHDr73l9rUxWYzPhotiJ2+IM
         jcTQ==
X-Forwarded-Encrypted: i=1; AL+hErHyR3XtQftxzH0ghh5sCJXwoaBE/nrrC7hVdnIpHkV89OpMJ1TDSvtXcm3teIAY614EjQgfzqZT3p+pzsVW@vger.kernel.org
X-Gm-Message-State: APuU4Z9yoCOeronjvDq5UqTjzvLsHxpbZWxzFGuN+wB6fd7xaV6oDs7r
	R/FFMPnq7gWx0sEsQYvfNEnB/6DscWzooYeXFjwBlYs918hR6PFpTYCKt8oCLfhp52wDDBmyvHC
	F6O0yZSO6SJ1yqCMMmg8LyFxLfKm5p533AAMTO2Y/bLR5q43q/6kOV7xU/L5D5TDmU/lZ
X-Gm-Gg: AZFdTZcwG8XxHBjzV8RsCjx7Axu29ofZ4c5Nf5q9A8EkseUMLhu9MAlAbKcqnG6CFuP
	E0ehpemaEiZHx/SMli/CQcu+yGGoG2BfGFUz43ZMITj5ph3beFbxbU3N+7HXmmP2m7C9Fpmxeic
	+zr4Ndy5m1eEu/+Dslu5m2aznAx599p8V+Qi4atJaSymal6PPa/CrTeX/4ieAamkPLTjDkvWeRF
	l5LfcKqPAdta1BlIY+oxBKXo7CYNDcQItpID2M0nqsT8NphGzTk/9PO9EaM40Bct803Iwxa6IgH
	08M/lIa55MHhBgwW7585WTCGZ4WDQ3YcRfYUD70aGkzi2Gi5umuG1iykcTJxkYtzva6PznNmowp
	Sk8im4vTKKGCFamqKYdfde2Ej3FEsrvqJhnEHREg4+AcyRjgrDp0sKUqXsnniOszCfphx4Q==
X-Received: by 2002:a05:622a:7a0c:b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55e84fc5912mr11973841cf.2.1796813431206;
        Wed, 09 Dec 2026 02:50:31 -0800 (PST)
X-Received: by 2002:a05:622a:7a0c:b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55e84fc5912mr11973521cf.2.1796813430734;
        Wed, 09 Dec 2026 02:50:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7a18sm68928066b.29.2026.12.09.02.50.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:50:29 -0800 (PST)
Message-ID: <6f100f27-7307-4fba-af52-dc9e3b2f285b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:50:25 +0100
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
Subject: Re: [PATCH v2 2/3] arm64: dts: qcom: sm8150: Add BWMON nodes
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261207183918.284220-1-val@packett.cool>
 <20261207183918.284220-3-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207183918.284220-3-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX1tx2GYAC38Ab
 wZyCmmbN6LdREiwk2qWFvdM7k1kvNFee+ICE0blEUY6KhUAZPNtLKVdMd4nMqaimZUPkwB6LZHE
 27SylYlzhnvHgN3F/7H2fCk50iqdGOg=
X-Proofpoint-ORIG-GUID: ierWAh_hKxcZ5631XATsU1CA6Z_92vvN
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b193278 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=jTyTHdmRRXAO-zSSZMoA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX1ouhQ3Ppe5m4
 +B7cZPLc4v1eH85WYmt0L1j0guvVB2puKBFT5OqpMH9i/t9nDAncema4t6JGteuOb3J/Sc9wZpg
 iAZyW1qppOBBwqGYaNoW2a95SYpT1R+F+kVvWqf8UdBU8IR9nnTfk0/n5Kzh+YYKlSnSFFs3bH+
 EtG8F65366PnxPsE/hrFBSzPvTqfOwI8hPg6Kpz4W0OP/looVlMoTmqbF+RKopPetLuMa/kpNpo
 e4vzDIYR3ho6dZq4ZokeUiXFSpZoR+MSoiF4qFJECgZdmqvFYumumiV6zWAwSr4o9Op19e9DT6L
 G5FK5fdXNDN2c0fl1QOdt/uRL3F/xJDr0eb/EIB9SptbLO9bphlnbjq07CkE06OQF9bexqDCPcd
 lsbErjoxC9J/fSkcyqVOOZoLBowKuTO3e/aH6sqhj2hHYPa2ssLVbA+Dk8QI1d1q+kanndDC4Ly
 UuTnfl3k8eC8Pq7qXhA==
X-Proofpoint-GUID: ierWAh_hKxcZ5631XATsU1CA6Z_92vvN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090039

On 12/7/26 7:39 PM, Val Packett wrote:
> Add the CPU and LLCC BWMONs (skip the NPU ones for now) on sm8150.
> 
> The OPP table is derived from downstream sm8150.dtsi/sdmshrike.dtsi.
> 
> While here, fix sorting order on the LLCC itself.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
