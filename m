Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603286;
	b=Z8weR9yY8VBDkxNCSGHH/lTAzjidFHvf0eCfBKwrrJZWNdn/x8xZLEfEGSOnFwQRGJ8K
	 wOoUGt2SvRXbzjwARb0FDns5Js23L7ky81lh8HVoYwguVHe6vxFULg77vI1dByMWFUlZD
	 J7wuhxFz7ZU7LHDTuV9LSxnGIpVeQc9Zes2/s3sS7HxUwZWkwvJug7F11TFYQiYGyNi3J
	 i0IQSCCAA8mf+auJt9pJpn45zMWKbOCg3EJU2QypsootXyc0Az5P0HZAYTknycW3XJACY
	 6WWW+Nanf2x7XGj69sVSAKOV9UcD6NCL3EL27gC6rmtmTzmELZTGjckhHYXX4V7HkqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603286;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8iiMBihP2gU8msPHomMi0yxEpkeYsix0eLqVthj6DSg=;
	b=ngKjVqL0bupZCNcW79LloB6fGNk0s6S/+de0Cg+6rR28M6ZeIeXRv+FcnPcGkGtPVj60
	 uQ31Jh18kYj3JFsfui6+c78u0wO1qzCe5f1+7o03X9qu3SksiIjHnFiTMaCdS46G+vtp7
	 nyczfptew+Vf7VPp6Xm96sQ2whgJ8+wMsfsRzyTmwEypRkqiI254xDnqaGTRfZqll4l6u
	 z+N7la6MZqtgXeIHJQoH1tmncUPF7o37BpBuhiKHgYoitYmTyUFpvX9GSRTu9YE3099l3
	 W2+hDUbLl/6o/hKE99gbF9PmFMemJNpK/2/QxEgHhNK3mu/u2z3tBWPb5hxsPN6Z09w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NCIHwS4S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRyk3h5g;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 598D1606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 598D1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NCIHwS4S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRyk3h5g
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg33I2620347
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:14:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8iiMBihP2gU8msPHomMi0yxEpkeYsix0eLqVthj6DSg=; b=NCIHwS4Scd1US/8U
	VjDuAUqK9bG82ZdZcjY/uTSNMqu0WcwUnFKr8qwWwH9HxvH5GpVO9W6xYK+7bpUr
	GehPpl/RYF/k6e7/12rhOBNSjY0MobBnqhFxDpJfUvfFT7dyFaMK+V7NSZLFCKy4
	/FsOvUWiZr6HVA6883dughnKUjlBuZmNcfamJE8NljMzLBz4AnhBahV/Z3/uoFbf
	As8SHj0CGbXdPwctjitivU/aX0Jp+HB7GgEpehyHTW5vi311nmVibCaXSdJIipBG
	sKTgy3Fxlz7AK1vYou+hyxih0Br4oQZo3uhXcmvnszKe00qNXpikrlRvBfqKjzwV
	yfGBCw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ac2ta-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:14:45 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1210f6638so127459e0c.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603284; x=1798208084; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8iiMBihP2gU8msPHomMi0yxEpkeYsix0eLqVthj6DSg=;
        b=dRyk3h5gEN5QC1ONspySQoT0VsDqwm8gfGe6BvxPHjSGz4C46gEHlR0AaaOCSA31di
         XiUNUEpyDfjKVf9DxxTXH5zgYxYeOgRlcChpYsVoo+n3X4BduvCLCWPbMPlxUIBn+XB7
         eNyxsCB+PQAIKkjdUBYVE17a4Yq3kxvKN2z843Vw7j0mEBcSXZIiq32gsoAgyLoxGGWK
         uPIJVenPZaXeC7wqWEVhj/ACSTMnBjXLESA1Gz+NmmfGOpRMNbrlwrLfTwpDuSNC3/qK
         n9Sy27ulskbjL5+a2avYM4U0gk1XhuyLDhmCUQP3bL9HL3vZ6kaVe9KFoABwxMu8I2wZ
         OB3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603284; x=1798208084;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8iiMBihP2gU8msPHomMi0yxEpkeYsix0eLqVthj6DSg=;
        b=gWFv8pJQ6eyy0gATQNEahtHDr+oa1Yl7OHSmwKY4m5LMsxpIxrRUXV/TTguMIqZqh6
         mYgiT73OFehVcCf1zZ5EOCqhimXsniNVKw13949opV2b0q3Ox5qX4v18sEj4CiZbPKcn
         Kc5TBlE3gX85rqVYeOk1U1T0fPFLZauqjsOzuj3nhFSeFFbfGfR8KOxhhkwqK935mes9
         dbLbNXh8djLUK5JRj6Mb1oWnhpmPDYVh2ZKbovCGrGgqE2kR8T+APEKErz7k9l0UPfqi
         SOdc/U0qLnVbeLyL7gUrQEOZzx3C5UsXfDs75pCbtVpqpYkuKX53AuTVhXvCKZ5wvCJT
         Mu8w==
X-Forwarded-Encrypted: i=1; AL+hErGoDlMmpkSFmYCdRPHf77gZ/IRBpxBaNpvZ5Msqzj+6OVcpwAwpEZGQgTK7V36wGf7UTUfOHob5s/oqARa/@vger.kernel.org
X-Gm-Message-State: AB4q+uG93LbNt5XIsuPR1l2AyYr7piSoijyGoFuZ0ohuMOi74u5MEJnc
	mtKo4RQkDLLiE393ZOEfHjIFjrbWjjbaQWiSmHyClizPLlItwfkS9uSfRN1iODRZbWqaNTsVDrb
	ef9RXG6TSYITkS5Pl7iTh/Ki3gSJ6rUin1CxGU6EQZlnYn5Zkeq1FsuaVT3kPHjcrhL8r
X-Gm-Gg: AZFdTZdnrNlAc4ie4eOfldr6TeKD/f9XnIjUQjh/+C0jJ1wA7w/cmHc5OD9okp67Pyp
	W/qUTcIXXz3KqDId5gcOGer+ldPk9QcA8eoXRrklOpLxtbhkJYcVTn4h5sHR7N85bYdHfK/+4JJ
	K5rzSSXn1eGbRBTLuW6H7uB/Nu8xeBhPLDBRDzO3L+ZUhtL3CqLZjX/KYaqAuDzJAjpjyld9CpQ
	55+0pPs8KSRACKebb2uVvuVu6OjXQ98VvSJdJfDVT5F0tlPkYOFYrHgy7ZMRqm99f5xOBwc9FtB
	CGw2I+Ugc+n6GG1qTILy4j8To0vfvhfd9JqYiXh2ysQB82KR3Bue7yYcfLwNguiEkFjFKG5w+E/
	D5yJUw86Gkz2HE2ihguHEEaiXO0cuwaz/DEz/Fic+3NdKrOZeczRDkCfIZpD91yKaB/qyQKifm5
	h+Irbsuw==
X-Received: by 2002:a05:6123:551:10b0:5f1:be08:f35c with SMTP id 71dfb90a1353d-5f1bfab4521mr3116323e0c.1.1797603284457;
        Fri, 18 Dec 2026 06:14:44 -0800 (PST)
X-Received: by 2002:a05:6123:551:10b0:5f1:be08:f35c with SMTP id 71dfb90a1353d-5f1bfab4521mr3116290e0c.1.1797603283922;
        Fri, 18 Dec 2026 06:14:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56be0a56b4sm62748866b.31.2026.12.18.06.14.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:14:43 -0800 (PST)
Message-ID: <a0848da5-56cd-43fc-b1c8-76a31b2472ec@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:14:40 +0100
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
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: eliza: Add CoreSight debug nodes
To: Jie Gan <jie.gan@oss.qualcomm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
 <20261209-add-coresight-nodes-for-eliza-v3-2-27c6c426b49f@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-add-coresight-nodes-for-eliza-v3-2-27c6c426b49f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b253fd5 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=wkgjK99CwNVckLCYi8oA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX/F3kLxkZALKj
 FQwEtehGQjlwvp3iQFRrAEP0L8ebtIoo7oWjqegha4d2dlr1q/FQEWAnihLj+mL4enWxjaS6kZ1
 cOOTp1wC0r4/xCTkzBgZz8j58fokUF8=
X-Proofpoint-GUID: GwTr9nTVJa2ilgEbKiNzbxPLh2TX9leB
X-Proofpoint-ORIG-GUID: GwTr9nTVJa2ilgEbKiNzbxPLh2TX9leB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX1CO0FKhMChPY
 SQ8e65knLNz5hwQALnE/qGDgchbndf8URt4ceFuS0EwELv2gDf1mZ7smnNN1/h7L1pdEXe0+Yl7
 US7lxUXvYidfeTAg120kdAti2TZkn/MZEII6Zb1pxsQ1KXIef5+nzW1BEQIbc8vFXW26xwNCY8t
 747Hjobn6c0LRV6zPXcRGCdRfOz82RG8Be5/slU0hHeUW41xA79GLwompm1Sb5kPgKpy1tvfrfR
 URxqxKRHipxC/uR09LqH0n/Z4CxtL2jRtLemUJU9njXE2sY4D5tSNkamr2MB6z7eU5EaIO3gpOa
 xOWx4TbKIPV7hp/LPEHVrUk8H1UOo5C8dMqxw5wot+/piWSjk6vEu//bGX+FB6c8eLCFWFKsMEv
 jGK25m8r7vl9WXCRzzcGVqSfv2y8AHrQitHcDdbKDs4fL2dfUzIW17ThPEVJepLIOA7GL4JRdtI
 n6O44PQoJVhaP7TrXCw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

On 12/9/26 2:44 AM, Jie Gan wrote:
> Add DT nodes for the CoreSight debug and trace subsystem on the
> Qualcomm Eliza SoC.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
