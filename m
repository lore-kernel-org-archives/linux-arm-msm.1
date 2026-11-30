Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043652;
	b=oaUE1iGwi9xtLj1UY1L6tqausNJGFfBEMdTpnhCRh42V91uA4Sr2nETvNKRvu7nGy1r9
	 IF1FnkxkM3nIYgvjF2ek1bmO445dYF0A0Ecz0+cHMPsCs4/eaF/ER8l3ScCqtnykdIl74
	 FmiMXQy73j8MMSRYfS/tmJWtogOFPSl56gzsaHioNaSkZSjlcyPSCyaWGTiYZnS9I5qSk
	 W/gp1xwa7S+0QYhucLaK1zLdyJcRtnS8RNHggkdbvGsDI7UyeN9t0OjMwjyfjnNKEt7pZ
	 P+hDPlTVcdlF6eD2vAkC3OYQGwXmmwWXLpYU3rI2Pg0DaaaxidUS4aqzhPpXijaEIOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043652;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oKw7wLSJlbPiczohRKjt7NxesILZCsB4TO57cVUk7F4=;
	b=XkcscBsw9LhwlQOJjyXeJU8+GHQRpUldqbzq3Wr0M68RF/9tNy1pJMENnczZfe4WG14u
	 s8Aw8F59oMq/oAFqWJ3LGAu7eKhQT3HEy/crrtHG/p3CU3DpDY4Oko0RBnt49zpqy5vfJ
	 pBR2BjtcSyulmjbuEpPjkH0gdc7X5r4INa9JSyxV++Dsq/r9IFphoIwIglrkjBHEgBx/u
	 m1Q9SQb061JwnSrOWA4BYufNcfyR8HAsiVtnOq/SRc53H9JflzVOVLoTDdzjNqBqJkpa0
	 DVJBH5gTc3d1GMNJFFCgV2uXUA0eRXp0fxt+s8lZWNNr0XmifIdBgGPXmxkXsCZp7yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFCDw4Fq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FmKvrth6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F28D4606A32E
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F28D4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFCDw4Fq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FmKvrth6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3fKx1431368
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:00:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oKw7wLSJlbPiczohRKjt7NxesILZCsB4TO57cVUk7F4=; b=GFCDw4FqObou5Mt6
	kLhXTvf8LZ4p+GcxppFyqYm+Bt0EZfNzRmpkC3RcWtjfWoXnHz3qs1s+Q2Is40cf
	ZIc00oc5WZ3xYWA7If1MED1+ji8l37LW/t83gmESt/GSm20ySvkdlR6SAfdLy5mk
	I6MkmN2cxEJLKfs4DkvnTZ6Kc09jvNeB5qufTSPGFihy8/cMcygnJhuIqPzDJ/8V
	LdmJnHHRzrFkj3tavS2Oo9taYmdmUgHH7UzWX3YECM0xsqj4Pta+QTiL+A5viDZj
	GCG6uxnGddfRMqyABWSLpbeIR9C3uiX8X/wqofniqfFeHfqD4pvNEFLvhEbde2Xx
	iCqfUA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972drn6k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:00:51 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9460411fce4so56113885a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796043650; x=1796648450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oKw7wLSJlbPiczohRKjt7NxesILZCsB4TO57cVUk7F4=;
        b=FmKvrth6Do87+frizeS97LP3zSpLNVwIsOWGTcHd68FhdB1BPehH3E7oSjmXl19yAH
         9qQZcZ8qszDgr8578NIyJ7YIIZlCa0tMruK8+PJTF0O0IHJIamUlHvDU+eozFAup5OmJ
         mGm+dM8HI3aRZuMNXx4r028OwHIcjFR/nqtnv2V1i8VKS2KuHCWRe/WORErbcXQQwJR6
         hIYOkO84lSX/62Gwju64lGMTmr2Za7Srwh++X+xoGVkBdgJ6N4PiqMQsoHYnrEytQbk2
         lvgpQ4YRCFxfaNf1BjOVqA1FUfIT7EkqhE6hImrtKfodiCLVD+JS3LAgd294dCoUWvCd
         9WsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043650; x=1796648450;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oKw7wLSJlbPiczohRKjt7NxesILZCsB4TO57cVUk7F4=;
        b=nfcAvwBp8bsitCo0zgyvfTUXAGamQUFm2ZEcIh3EqZ+E1rMKssxtrsXYLZeArcLlq7
         +FeRJD8fxh5UYqNN6U2RaxYkiHwN5yK62FrUIJyqSLLJvraktA6QxY96F2YAYIMGh0MI
         G1+8/aYwXfx4/HJ7BgSuQ2QuPfFnrkHGlTIv6F96/yCeSpirg7SfNNc5U36zF5xcl8k1
         3DlVNXFWpA6m7yPyGMoXb6+jllMwPREtV2qmIxkSkgbfwJYO9cyhXOXdrsMPGMqEFW8i
         ams19vZ1yBFDP+lsaXTSUywzy+t8xNS1r2ldKzcso9wY5baMdAkTVPtI5WGJ9f45oE3B
         MZFw==
X-Gm-Message-State: APuU4Z+8uPUORLHZOAmttaOVhxcog/LK188AzWa4GyxN12MJgnwALaQY
	M+6y4U2VPf4VVqxKmgT0y9N5+MmfZK/vuSvNkRk//jodiuI+4HxEer92jG37xUPH4T2Bd08aDPO
	MJWNwG6jTxRVnE+PsCqHgduKJLb/awXuICy27H6/MhikEkIq78RNXHf1hby0jRzd6PeHW
X-Gm-Gg: AZFdTZdzNR2Jf8bwc4S5cHD2m44k/EpazPeZpfkz3h2BOmP41namXxF2My2il/NaSkM
	L0hJ6jkbhSCVFyDhO7IQ+nFFgB0IEIQpXBFyjswZ8NG40E/UZmtVZ2kcZCrJM91/t6hZrz0DYL4
	Cd3HGNfOm6dZKB7VMVYZZOOb7cw1wpMkenur3oI5lqAnqEUbUI0lRZH8MR+Z782Svgmel2oAxvM
	vw0SMBE1jgLeXJbBoW8DqcIzBuGTjeMlWh4uFNicP25SqKLVgq4lPgBKI4mfK/tEQqtleYUlSGA
	+gM1h8c8H1T2IqHHHhQYAoklHYjWML6Wrdv+CsJKJmPUncYzMokzTMduonWOhDWDAOV/RW5yeDy
	IIlkh4fFak46iSW8HaB366dUSLTqTz/TUXgFF/gLvKpt4q5JNe0D9r8UYV/UGDbUBy1uCASU=
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr6236252785a.4.1796043649908;
        Mon, 30 Nov 2026 05:00:49 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr6236241085a.4.1796043649177;
        Mon, 30 Nov 2026 05:00:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc316bsm1148021366b.56.2026.11.30.05.00.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:00:48 -0800 (PST)
Message-ID: <4adfb2cf-319b-4cb3-91fa-0c956695c32a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:00:46 +0100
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
Subject: Re: [PATCH v5 2/2] pinctrl: qcom: Add Netrani TLMM support
To: SignKirigami <prcups@krgm.moe>, Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127-netrani-tlmm-v5-v5-0-f60f7b45c3dd@krgm.moe>
 <20261127-netrani-tlmm-v5-v5-2-f60f7b45c3dd@krgm.moe>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-netrani-tlmm-v5-v5-2-f60f7b45c3dd@krgm.moe>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: xG2mFaZQCN2fHeMf_BenTmQNSMG7DoxR
X-Proofpoint-GUID: xG2mFaZQCN2fHeMf_BenTmQNSMG7DoxR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX0MgVn4zASZ0m
 WUehe6lAtunrWUUnNcWmGdhBtwp7hnBZKXc1LxFCOdoRoKkjQNcicK2JMCs5OgW2iAFRkzQ7X/I
 9QYX9wEhYyNTDRHXg1TMI0MUsk9IbIkz5J2B/3lsEeJrF792IyU/tLl+aKm34uhoTAWC6fO6MEG
 7uAE5gL/XmCn5A4rTe4HTsEtf0c34xwlwUxgWAZAwLHte4BDkDjSFpybSIutxRMQZ4zWDBQXGXn
 6ZPzgClcKThE8I0iO9ZdfL/gy4FiqsH9BNVM0iXkGigYVrD4XkkZcKd6XzN2fD/vXmSTajBKH1s
 6bU1OgcEWkYdIWdDfxLHswpzNx1+jtipO/gdAVDgFe3RD3xdB3da44tm1tq/LDkzktweSL59YCw
 x/A5GlBVtvwYz4LMdORClZU8sLk2c/AWSoDqD8FwS3eUYP55Ax/nZ2pNsHPjtInT2BaoutOeQoJ
 uNBeftIkO2LevWC2mGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX4AE3tq52EHU8
 Ot+CpfF4Xh6EnSCpkdrMlFFXp1ukT4OAa8sjII76Ma0NAFXi1glaqvpK4kQFMhEW8u9Ic8tC+H5
 /CVjNZ5lYhD/bbEQ5ymQw+lnWMf1mvs=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d7383 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=L9TtxRHmsHhiT3p8ir0A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300051

On 11/27/26 1:51 PM, SignKirigami wrote:
> Add build support and the driver for the Netrani TLMM controller, which
> provides 142 GPIOs, pin configuration, eGPIO and dedicated SDC/UFS pins.
> 
> Signed-off-by: SignKirigami <prcups@krgm.moe>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
