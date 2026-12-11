Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989993;
	b=SeqqwoKw4vI2eqW08SUJapiHmEYQGmMLY5PE5d4obKsXH0ehF7BNX8xvR7V4JtTFw6mY
	 glr9lW/eJQozY0ZipxdPwoLAEgYFpf5nBLXGLhRL+AgGBWvJhzNiFrb/PeHrBVxZ2VHDg
	 niUAbYZM/Bw/BEuElLvVYCBdbdMt0l/WC+B0gizKjejIwcObhEm9zEOenBUMYmETpEnzH
	 ReE66av5ytNDl966ROmF8C/yhuUZh6pZenWEUAkL2NwwP+hswD7yK+VddPzhoIsIzBj9W
	 r04i13s5FVIL9CHBSD9MNXMUYiogOp5XFI6HoV6IOnIalbOtf26j+K8sgXirRojwZDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989993;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=;
	b=ocdEcws0vrB3kuODf8aJODSHX+4FAku8XX3hqcPUvs3s5ebOhNDlEyeDkLOtAQpfPRHF
	 UhXOjEN+cpCzruGgpzrnpOKYfaYewNYTSj63Ryd+UqrY/nK8IjoFJ5lJQLuh0/4pmqi9h
	 4ijDVotU85E48TuJjRCjtRO7l51DU6H+sja+UygAwNKzyamxaVZZW0vg2wGLGXR/E05fP
	 S6tfIAOkdgpMH8wCMJ4Y5Z/ZGS/nNvvb0uWWL7EyDU0DwSinenH2qAZfSbJj1Ics3oC66
	 333VcNZzBZAnGAWg4wft0Twu5gYHTmfKX8dnN8idQYdevFnRdF5by4WIz6B764IxnBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ispdp4Gk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZEGWejNw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D22E606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D22E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ispdp4Gk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZEGWejNw
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pUa72019465
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:53:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=; b=ispdp4GkcjU+VBJ1
	GeO+VKa6YTpgd0+4NO2ztVabbKOLAZmMwV/dH8cqydEB6yMj5Ip7SicD7zNEYL37
	cfx44egn5kR1MLf6WZ+pbr1ahrwHgvjTZst9hvhi3rlSPrvN91u3UR1KHZB6snoB
	W8kLc5VHrvmbTRxi9h9CLOsEwdXlf/XoGcYJJme4Sq9U7CDo+7Ehe59Fww9oBHbJ
	7pLJDONN7cCBvWQq+VttBA+jEUCGDtI98FB7xE65TUpNT41U43zuB+oPjL4EgZCC
	mneM98wF9qJkqoM/d6QU+EXzl3jACpYFbytOqHs2EVEW1A45fzL04a4Q6aGduadc
	LtM8yw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1u67v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:53:11 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921e105aaedso695516d6.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 03:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989991; x=1797594791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=;
        b=ZEGWejNwNp9LieGPi+ISBpnPtps2DdVmNCy7Q1THzmzhmFVdpc+HLoFp4msRbAvNoO
         lJ570pBiq/qZEA7WHDaSUtTMki6NWsTUok6n2RnAEjlksadtdAdaZJqgTNU9k6N/lgy/
         1KA210Sb4wx4iCsWIlexsoLlaSRlnQ0cKk1ons6wcYjO/N7tfp6yccShfIDHGP+zwz1u
         Kn9h4/TULxAPX0pcZ/AtV+/r52peDo//rYyw1lt6O4XqGcTlWLc8sLzVhfDWl+3uis81
         Uy45ERn9p+Flyj7tbjExuXdNpb31julLB5DulCsf0VbYD7L6c+CIQ23aaJ1/AGtI7RCn
         l78w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989991; x=1797594791;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=;
        b=TJiEus3Z5Fy8tkL2y4aww6pBcUaM8iKj5Mn8MFRwG5RKhjoN0hGxtYI6IQWCQkq8aQ
         E1HGUaB36PZRFgXshWTL0ECC5WwngEKuu3bP1dexLOxgeVks2kpMqgcigPw1S1r4DB0h
         43emGYp2vlkK5/xvPqOb4IJVws5rEKpYKNcdGhBDolWkY3VpMNfoJ6cVbQKI6iCsAGPt
         2905or7H2+rNx09mJ0WHK9DJY7z2RhUkpD9H9Vp/qrJYElkS/nKbJSCHfGLNExvQDkYW
         JC6bq14w0cXmJ0htEPYCEA+5tCcWoiE6BjBfYYSbkq07VmwViFBNrUxFssmVT7Le6Om6
         vkZA==
X-Forwarded-Encrypted: i=1; AL+hErHrhT53NV8tdYRlost6yIhFc4Y/Ucjkak32iNDb+HdAbyq72MYKl21vm+Tq9bB4Epd9auJpBs9wJGpYJjip@vger.kernel.org
X-Gm-Message-State: AB4q+uGoaJ2MjuKfUNjSc/CDk1TtqjH3f5JuuhnMLYOH/MxeYi2VnLhX
	KmqdtgcwDL4VBSfKLLOIhW8cybyxrJjpApbz87XhWcV5Bos0UySMiKyoL/T798sGXJiE2zIt6or
	EfaMyUMx+4C7WI4KWLk65tejmwCvk3aEp2Hu7Y/4HLcY4j9Nn1FyeFCOZjCL/Wjr+rz28
X-Gm-Gg: AZFdTZfxd9RKmQ4Is54cuceKKPoyzDry9V60zi/9GYhj48ryqjbqdJ16k0MolGgLX/K
	X4KBUjbezlUdhX7LsUkuGAysUHxDcSiZ6Xen4eJQlVlp1yp+Ba441KGy4zPL9Jv2P2FpVT66ZOZ
	YQUVxxZ6kuW7WUM6jYki3s8zZpBUjW46NpfSzwSPWzFqHIwJR7mBUg6TtIK1+GR4S3v9LuA0Etz
	DoaaDtRgKYjcWncIO0UqFfTrFTwT0WH/SCq1XtJlMoNYZSYwCOpIrdkpkEz/2n0XTn3vqnCDCN2
	n3KJCjOhnlt5HyTRJuuWovFSKHrb0QIla297HNsLK06ow2Hvo/iNm9dUF5hVbY3skJrpNp4XarE
	RBrqTEQkrXCHURiNrdmxthGR0c57h7CDMuzhtxTU1p/fyOg/vrJXmJWyu9HJm9mePO649YCA=
X-Received: by 2002:a05:6214:c8f:b0:921:de0b:11b1 with SMTP id 6a1803df08f44-923e447ff5bmr46170486d6.0.1796989990649;
        Fri, 11 Dec 2026 03:53:10 -0800 (PST)
X-Received: by 2002:a05:6214:c8f:b0:921:de0b:11b1 with SMTP id 6a1803df08f44-923e447ff5bmr46169826d6.0.1796989989929;
        Fri, 11 Dec 2026 03:53:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aafa55sm76157566b.58.2026.12.11.03.53.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:53:09 -0800 (PST)
Message-ID: <5bac2bef-d412-49d7-9d41-1b81b465630b@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:53:06 +0100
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
Subject: Re: [PATCH v4 3/4] leds: rgb: leds-qcom-lpg: Add mutex lock in
 lpg_pwm_get_state()
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-3-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-3-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX1bsUoHkGLF16
 pzMbRUqmgACbHhqwcR8EbxOneDIyb6kTnMtO4GaMZI8jgRzTRfCUKo+DAydCrNb8C33+I7gS/IH
 gBuykb8jvwKEpHUzFx7TCqXXKK/ebmODTFaOQTfmGy3qOQqXv8gzeZRc/Hndr9yOCQFYTebWIgD
 QQoMnups1ncn6gJ9lqd02/OWDVcNkwzvBbBqKKd8jfnefvOhkibboV7pK2Xo/nogX48w5uln3gq
 fvwuJVMkb8tRoSfvvE+my+5UPKx7GY9qunrUbtyFzr1b/0a2GGaL/Ei2xePCeubNDqVZ48EuR+B
 /DsAF79xD4wpmMalyEtyyoQ82strlEySWZvAEJ4C1ZsX3dMJ4tw8pYVQJBVYRhL4R6PzhTpNGdL
 MxpSEmeRzPiOqum1auxfs8DZnVvfBOCs0NDJiu066P2Wq9cjHEznUqFmuDjaUgQqdI0ET1iQXCj
 91mTyvhkI/5LnStU02Q==
X-Proofpoint-GUID: vKObRu_moIRw19sKOLyUc_GFLJkxatiW
X-Proofpoint-ORIG-GUID: vKObRu_moIRw19sKOLyUc_GFLJkxatiW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXw55YHJyumrMP
 edPmAoF+UMH4YR3hM/T8uoPUYWKt6CAFOieIJm+2+Z9cOqrcruJ7GLHcQ4grcpSouJJKJFThvFe
 y0WLORrFpG2Jd3+up4qgrLunTDz1564=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1be427 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=sxZLbOfgB03FKy39VwoA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> Guard mutex lock at the top of lpg_pwm_get_state(), to make the
> register read atomic against the register write in LED callbacks.
> 
> Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
