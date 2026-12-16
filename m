Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429475;
	b=t+xvsMf/beFQWFNppRac7hX+pT5iLJXJmfgZIKFzS2Wt0WHuVr2l9OQmAJNzKnq3EbRU
	 YUMdBB6PRrj39FMlMrNBU8eZ7GikujpgkyWaOTHix6M/YjNYSj5zckicbqyvARhZ9H/2X
	 rnBgTfjH562D6c42KshkH8ex2nhA0epnedkFmXTJ1WBWIRcpgMIwGaL1X8RiL9zW1DJQ5
	 65iRUWFQHL55eJHGCA6a2kigTtTBAo+uhVD0Ha019h9PP/nAYb6igu4MGZA6hjJlP6x2E
	 kIycLRGtKvV4BG/tEE0s/CYtYZqgpWItMsUnglUN5GC4J9r3MYe74oXVb7WlpOCzcRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HeezdJnwXzET59dpI7q7eYzlaSRicGBRDjiZdsp5ZMQ=;
	b=rcmjhX4GH09NDSujKrsSQF9b7fUeMBihsgXLEGX4AU4b0axKCR6ydUObmJzbn/ZkVN0y
	 yOEMhP5kUfiTFk5BDOOPsQJGry5XHNP9u3OS2hWvT+rRgU1qEB05BMl+zFWuW/UbVz4cA
	 jNmN2reWy5Eiu1S3Ad4KqYpS7kNXcnfP4hWlCD7idLNGWO0eXgsbcOOTJ2bbucPW3mzaX
	 +rasrSePDbWL7Z/wDUKNv1wjZ+RRbL+/e0lLDaXc/JnP+mj8WnjMFFF2ISIh8bsMkKPub
	 k2nOfAKxTpBmZmIKoqnNY351MwSQmBgvFZnLKnAMMHLUhwpCACG/IeH2ck6+PG9ESlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fRIq24Jk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bDSv5R3T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27449606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27449606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fRIq24Jk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bDSv5R3T
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEdm3506326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:57:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HeezdJnwXzET59dpI7q7eYzlaSRicGBRDjiZdsp5ZMQ=; b=fRIq24JkBpCvjWFm
	YYSAjp9LdKUEJl6/Sz5BmqMJAobSmW+vvrp8VqwIdDrHNHQagj81hfpiP0LTNAw2
	66eah2MN/HeHtZ9GCQXnytj9w84g3HME1xtA0pzbxcFVsNxClFA0HIRLVphyGAXo
	PPu/avSdfpQukn1g97HSrwrLNa22IbMDWR6wD5wlgIxnJfBsBmHZPamu8yI7LxKi
	cD2ly2NXU9sJPXEBmPgqnOlUfJobUWaRk39/2Leaj16p/XIw3H2z4U5FKqFm7CsZ
	ceGYCGGWGWsC6xuZ+EVqLaB7l2nFliHZ0N5kekBwkXvPnDpR7ol1IhAhzaUu2pqy
	acSqBg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7u8uc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:57:54 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55f5dd405cbso4386241cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429473; x=1798034273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HeezdJnwXzET59dpI7q7eYzlaSRicGBRDjiZdsp5ZMQ=;
        b=bDSv5R3T8ILdQX4NHziUeIcKkVSyc0DgUm88JKvhmKmDnt5+Lz0od97lB+H//PL+Sl
         OUeZnZCJtkM8dalYnf3jlWHnZkVPwzxsrUvNBSmJLegfvEqbR75DRP91EVvoSokIx4yp
         KgixFi3qqNBkUjBdSA6by0bqvjsxzXQpYi21I6VgmKTTPTOIC+jtAo4n9/7FNMW49hpE
         oR5bKTm3X0ZvP9OiEFh/8waF1QnQaZvbVv6uEJmc2t+wpwU/NZYndwj50i1kUrceU179
         jxjLQW8Q8DXwNSPGES3YReviionOq67FUGeUU4k/stR9lWNEy+omfeXQY4WL3LKQdMy8
         xQWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429473; x=1798034273;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HeezdJnwXzET59dpI7q7eYzlaSRicGBRDjiZdsp5ZMQ=;
        b=RlLQNstiaC9vZtPuT3hetIzzTEcADoQCyTl0/HGeG81ZfGb7LTa5PbSUGASD25FjuK
         Lfs3dPQVtJjqmdyHI6R/pGt2bQsCgeTeDajr6wJO70gL1OOY7R8qt6bFTuSdNSCVDTr8
         jjj9q5jDFupAHivAp7UOX3+d2dS1WGfk3sqFrFD4a0Gfx6tk8e5IIueWcHghD/Xy5uj9
         tnoPR0Yng3gvqFeHiGINo7j5GATNlGcmZCD0W7jWV0HVJbW1IkN6/J1CV3e5iQ3zWDCj
         O9IV21cOMf0NWSWTnA6gNqvnc5VOWVfIHD0U1oPogB3pnu1leckEy4iDikVKUxA8U8j+
         7LHw==
X-Gm-Message-State: AB4q+uFdmKn7cYGKaxYJM2mRYdZc7nbi053lNepmC2Q8ytZdbKwrln1U
	ypyqk3Djf1+GK2zWTNS7gWbxspYw3JcYYi55wp6hkNBp7ap+HhmGHDVcjZnZANXun+h9BaXkOlz
	sZHJlrAQoLCa/Jh+2K44w6a95KXpCPi5VQ83GOJV8iaY6czuO+Xiv+T+h2/f24vQ4BNlJ
X-Gm-Gg: AZFdTZfMgOSH3oZi7/LYaJIac34+N+LB2CdABKq04MWYNFz9muYspjm/VntsOg7tksD
	qpxgvDpgN/Bfmw3khkvBwL/pDYOGNUsTpmqLwkCsZFmcn35enmvg/W9WSW0B/wkNVhbIEBGVqfK
	jYrz9g8RY+jEflVmMXadotsr0efwUkWQ1Itwv8sokNWvxQKlc5LzZswDQJjJykvnVq4PrgAO3gJ
	Rsm+EiMZvKx1wmGIcD3RMDfMgGPSl0J2vbISSkp/QfI+MC8HoF5M0Dyt7bXaOBcvoI3yaJgwDle
	s3++gPp3Q9FuJkoyS5NSvTx8XGO/2w7cbAKIEAzznlY78Tez6swJjT2SrnAxpmlLsCXrPMn1mIg
	zhxV0vEckipg+uX6/UzSf2Ge9kdeVoGk7kaX/3Fu3t9BfN7YP0c3Z53t6sHnliISIfwJtmdZnn9
	Y2YNimJA==
X-Received: by 2002:a05:622a:a70c:b0:560:4026:fa88 with SMTP id d75a77b69052e-5604026fc5fmr40975421cf.2.1797429473336;
        Wed, 16 Dec 2026 05:57:53 -0800 (PST)
X-Received: by 2002:a05:622a:a70c:b0:560:4026:fa88 with SMTP id d75a77b69052e-5604026fc5fmr40974851cf.2.1797429472668;
        Wed, 16 Dec 2026 05:57:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddbdecdsm6637771fa.13.2026.12.16.05.57.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:57:51 -0800 (PST)
Message-ID: <3841e10c-1b35-49e0-be4b-68434cc89388@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:57:48 +0100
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
Subject: Re: [PATCH v4 2/3] arm64: dts: qcom: talos: Add Talos Lyra EVK SoM
 platform
To: Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>,
        Monish Chunara <quic_mchunara@quicinc.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
        Sayali Lokhande <sayalil@qti.qualcomm.com>,
        Nirmesh Kumar Singh <nirmesh.singh@oss.qualcomm.com>
References: <20261125-talos-lyra-evk-v2-v4-0-73d768714a5a@oss.qualcomm.com>
 <20261125-talos-lyra-evk-v2-v4-2-73d768714a5a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-talos-lyra-evk-v2-v4-2-73d768714a5a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX+M+YmF9kL3ZO
 tnilXifhVH3ldfwav4/kL630QhYJL/YkddEGW0I8rxJmfBEfA13IFH4WVgt4LcBL9gKdhG0f9N8
 Vpe0BHILcX+QcmmsWFFo5FrLfiTcElFclGFdJpqifqZ4TBy9L8DELwYCZlaCyvwrJsTqvJszeo8
 /oPCQex/M6Qtb/nZAEkuaxk1fFn7/ZSb3rMU6UFT7z80DY2xGLv4zpuDXRPM8TYChnZQlLpGzBh
 dINCpYX1eepzHsQ0/48XkfM8wLbOzn+2ffHamhrLq3Bpm7NqBI8widjnYwBw2avMWiztxhgppDs
 Kxnh+pStklYwfoDTR2uFE13ENg31SiqdY8iqDjeST/ZRoKfW5SzzQVqOPHkBmo5ExEBjyKeSqnb
 77neFjeBJkpUeQYQRZBLEpzSpzkMXNOqmcOU6CrEQqFNBHlAKzTFe+DHLQPnUgdiMTqvKhLOaAx
 NhEh59BsKRTdh7ZRRDQ==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2298e2 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=HWVk1jCwTgMCda712zMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX+MwZrwz7n7js
 +Ei1IxyeVFpyb4i/5AW3DW/eQU3I4RvHmdaImpQCKQW295HBKpIeuy2O7rjuYnDKvOQcE8cA62P
 wEsY1jLvAi5Q4nCmmaY5dKMF95PYRAQ=
X-Proofpoint-ORIG-GUID: WSuqAdw6KRqDSKVrZdczz0X6yKKGG3jB
X-Proofpoint-GUID: WSuqAdw6KRqDSKVrZdczz0X6yKKGG3jB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

On 11/25/26 8:12 AM, Ruchira Revdekar wrote:
> From: Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
> 
> Introduce the device tree for the QCS615-based Talos Lyra EVK SoM.
> Lyra EVK SoM is a compact compute module integrating the QCS615 SoC,
> PMIC, and essential connectivity, designed to mount on carrier boards.
> 
> The initial SoM device tree includes basic support for:
> 
> - CPU and memory
> - PMIC and board-level regulators
> - UFS and SD card storage
> - QUPv3 (I2C/SPI/UART) instances
> - ADSP/CDSP remoteprocs
> - GPU
> - QSPI SPI-NOR flash
> - EEPROM (atmel,24c256) with nvmem-layout on i2c5
> 
> Co-developed-by: Monish Chunara <quic_mchunara@quicinc.com>
> Signed-off-by: Monish Chunara <quic_mchunara@quicinc.com>
> Co-developed-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> Co-developed-by: Sayali Lokhande <sayalil@qti.qualcomm.com>
> Signed-off-by: Sayali Lokhande <sayalil@qti.qualcomm.com>
> Tested-by: Nirmesh Kumar Singh <nirmesh.singh@oss.qualcomm.com>
> Signed-off-by: Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
> Signed-off-by: Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
