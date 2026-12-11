Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989704;
	b=BCFDJhe+SYv16t2knSArYGoYs6YF6NH1aGj9z+5grigsZtZR7CUlTlRm4YkwMz4Airmk
	 gNAk2HQA0Hd03nRUGrQ72qzpmhmo0vlwRUQRGrDtnVAGTCT+fhPrnCFu9ej5QwnA0SykC
	 y6kU5wKxzbjry4CK9roM+bW062JCRDfLe2EWK5Qk1PuE1W919CyGdee0kp7A8xfyMH7cT
	 w3vYcNEFYC5GyZNmbaxVBJLAaAQs/513VfAzyRBMw/qv6rFZZAiNwuygSHkVPEmvCEZSM
	 lNTrZ1XYGuhIko/YLZbLvgOECHNMIeGWSXbtgUIy70CkMPTjxeGvVm5doHFtFYJsIiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FkNoBnAXpzZ0JNnvC8WWp6o8oSTVNxUrqpA5HGBI87s=;
	b=2063SnesZ0u5gU5oaMLYZsLTKRV3hWJEShUgOf56libTnNq1zVMXaZWTDsKHJZLL0b9y
	 9vpbzGeqoI+Deyc43lrkpJW9KtV+PF1BuzQ2UtcNYaJQ4/uyV71KGDNl7md6fxSxlmcDE
	 wCxtfPUN8MJNvhpuQgWeNaaXdNepZd47f5h79tDA+Ymd804G4hjpNHlOkXd7vvtI/unPT
	 iz6uy0aVt9lDA+f+ue3/Q8EMZzuwNrj+7L6TTmGcLqGPme8DRktaYe9kZ0DedadSbSlV3
	 IkrKcGm3pammIO+aawMvmD6LZFaDhJBZSAGJmH9+ruiGJZtmvHhZco1eCl3wNaqHOBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nTJqurHL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GW1/JfEh";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE53606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE53606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nTJqurHL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GW1/JfEh
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVfB3513019
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:48:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FkNoBnAXpzZ0JNnvC8WWp6o8oSTVNxUrqpA5HGBI87s=; b=nTJqurHLhjCXfSPT
	kHDobHkQuuLsMM1IwMr8apiCJ+2Wi0+6ydWFkSMvYLL9Z7ILRTZ5gUx60P4r0fFX
	73ubb4a+iVDGP1LOHE4PgtYyDo72td2WDvtQbKyQ7eSqbxQgV/mD3OEXrYrwwFzb
	ly69D4+HGuWCGUFm9n/TYF1OAkJMpib7ie5EaiyTmpTT3XLc1Z3wXAt0DpwsbUAA
	r2tSD3a0uMiQ+TRMTk3TBt6FaIsbG19NhnaMGk+7I6sNYja679suELPvLZoQxkvm
	LsN5pEbfn9jUvkqPoBl1a1lWGlup10t6aaJ9FHaLdaFH3n89PuCm9SqGTQMDyAfP
	HE/hcg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdb4dx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:48:22 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92110774491so680296d6.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 03:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989702; x=1797594502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FkNoBnAXpzZ0JNnvC8WWp6o8oSTVNxUrqpA5HGBI87s=;
        b=GW1/JfEhW1y1yjdr350WAo4JIhmgl0hTd9NG78U789b2c6yed3Iu5LlwGhqhAL0qwX
         EXE6IDaF6rSd/SEv53w1eiRR/aHAzBTGJkPspLDdrVAcIgDxxOV0WvI0glbgaLi07Q+z
         cZfu0CeEWkOvUuFGdjBQorGq3IMFepWF7mnhoJjLS1LckoGSM6iFso9xSUlyIkZdBmW6
         0s2n21ShLvRt1Xvr/3mqOdFR9XBjpLWiUFHjXddS/0UqCmYy1nZCfxzpEiQXvawXr3fj
         qrLOfzj4wE4qhmwjhhha+/P0ybvykYAl+YbKMf4u1iarSg5/U0eO6v9yiR9ZychuqNWp
         konQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989702; x=1797594502;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FkNoBnAXpzZ0JNnvC8WWp6o8oSTVNxUrqpA5HGBI87s=;
        b=IAjiK3pQAOGSqVn3uCIWn4OB06JZRe4U+9Xt/JjaJSK6I7DlUazPokzrG3t3GU62o4
         YAuzSfEDaFqE3ruUEd/mWMm6GqUlyBFgjCUfODUhFSMp18Bfnz0d8xiC7wJK+Zs5QMc7
         WoT9d9pHlja+gS1jO8q0onae1GiLvaK+BZMQ2zpW47BgMHvYNuQtibH44rBqzJ4ZV5T7
         yGzo/ZUxiTAONqsEhAMX2zY5+viPKfIVgS/NYPIuL0naYx0fQdYfTshYa1K4JtPKaGzw
         eGMQJGSs4YjEhhpiCjepLK07P2aeLXWu+uenKJ0pQf8jOb0ZY71PnaJECTAJBhdrB9Sr
         +wdQ==
X-Forwarded-Encrypted: i=1; AL+hErFJJ3ZHN5VLI1R3OBvONSDerzgEWjQr/kKBzSB10zAdCoqd5l6fHxS62tiuFCqAg+W/Ibumo8ldeBsxY4wv@vger.kernel.org
X-Gm-Message-State: AB4q+uEcOzPIqo7tVqejdpVOWoAjqg+rKCI9fqhejjoI3OLG51fHCh1k
	nYh+12IdsGbKuZis35cKSmvDPSdrjPSM4H8v67CBL9yDjtXvWjWmdL9lxNbs3PBiZppTPoCeEe3
	RAKyBqLUid+t9h5X+GGLe8PrThQWxGGGu5OdAByDtzB8WKkZ+7XJZfbBOykQyMDXKMUml
X-Gm-Gg: AZFdTZe24iIEWj+BV96XZKG2xzeai4k98IAtzZnz/SZ0FElY0USRcRqEOZWfL0p83+i
	v4XT0ZiKzO0Rq4Ycc5pox+T+cVl368+UgieYzg7QeCeEZaQIYgPpFtksXujvDed/vruIUxinCSs
	Hj30t4sqy73vWRVzv6232tx0H/4DbcHLmO2DF8WwIlwzOb3X/tBRsd+WRiOYFwUfPzbIpg378qt
	YX/5Z5UfjJgn66j6zEOu76FihJa/KKkcSgMSJANJ4zfZ0s3SGY9C9/fC97pEGflANqvVKhuVWWp
	GT6cM2sSHKT5oQckDd0ThWbMiUawhC9sRmugiGo3dyi/N/0z59zmhBHrvLayL4D+2q5KtOn2eY/
	4HAGlTxDQTrN9AgyDiMIEyg2IwmwleQpVRbUSMlkPDr1924+VrqRDGv6FX7iKgpI6udaO62Y=
X-Received: by 2002:a05:6214:238a:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-923e49adeeemr44374196d6.2.1796989702000;
        Fri, 11 Dec 2026 03:48:22 -0800 (PST)
X-Received: by 2002:a05:6214:238a:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-923e49adeeemr44373706d6.2.1796989701336;
        Fri, 11 Dec 2026 03:48:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0994fd1sm70618266b.35.2026.12.11.03.48.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:48:20 -0800 (PST)
Message-ID: <4091a7f9-e01f-4160-809d-06b39b5018f7@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:48:18 +0100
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
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for "AD"
 SKUs
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: vDwgdLFHBN7fy5W_IeAd04P_9Ar8VIpT
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1be306 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=RMLNrgB0GX1jaEXqgPUA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: vDwgdLFHBN7fy5W_IeAd04P_9Ar8VIpT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NiBTYWx0ZWRfX7RnYerbrGpP4
 AvpKeHRnmDbkXn3A2qYGSiSroaNLQFU6Qc3WoCjnHof9Sr6wxn+PTYaL4soQ9vdkEIApOWCioNt
 MM4utk34x4mOq6zmSpCBMGtROFNzfJjELwkDBwyXpk8NeLsaJjC1RoxnKR6CT/sY/jH3Fd09FLW
 JCJbhLm7ONjwOQhAhzBg11HHsGOoZjEWxTIudAmlcBMtNhQ+IxcSJbRtRZJ1coFV6rumnIdMIF8
 m/TcUBSULxu5TXdxZPwRHv2OKukXN3DKNpEm1nwWCLImq6t3uCFQR35C56p7ZkKKXSOnb7aeulv
 W7Zh4ZT6WJxgwiR+A283wO4zjt735vIvyIX7rysG1LMmcFsh1EibXQSR5s0fsO/CY6WtQ+qXuuy
 H32R6ZFCVQNxbQalp3pIE7fDONd82roIT4+qWIDCuaaU7EK8XJcoShtEri/9Ffv4iju9SBLEXlS
 CW3Z02c3v/Zy2oWr6/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NiBTYWx0ZWRfX8Tv//MvT8xfw
 ygPTiCgoX2oGpYG05dJfCmTzl4i2AUQIVszau06Djj22vmgZdwyxouXQ1d+FgS4j5qaHdvWGaxC
 VORXllrwHhBjZLCX1M7UZrmr6uZPH3s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110046

On 12/11/26 8:43 AM, Shawn Guo wrote:
> Nord lite SKUs, with code "AD" such as QAM8797P-AD and IQ10800MD-AD,
> have NSP2/3 fused off. Booting them with the full feature DTB results
> in crashes when the kernel tries to bring up the fused-off remoteprocs
> and the NSP2/3 CoreSight nodes.

Is there a QFPROM fuse we can read and deduce the state?

This by the way, is a more common problem since there are various SKUs
of various SoCs where e.g. MDSS or camera are fused off

Konrad
