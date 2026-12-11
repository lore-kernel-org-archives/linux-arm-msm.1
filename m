Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000696;
	b=1+KJ/1wMHATNUID94tTNO02P3XC3lSRwUs9XN8cQPXtCKMw6O+M1eZiIUT/BnXzo4NYW
	 QudGWt2MAJYMWUEWOUYisLWj2/OvGkCNoXJ4y4bk6LIp/ERtP7tBoBmVYYosq/25VY6QI
	 DkPc2fCOCmaRXgCmgDvTqkmQ4m2KAFlot6IVellDAs7XXaZxMtKvXAE0rgJE7/uppr1OT
	 P2NgGxkJIlf1k5sZsVVmh0clhgjbNP1iVzJ8tjo2kJj/MF4excVMb3WRZWOwnaKulaaZN
	 bQrdO41m6m3rVxgBy4GpekBuD0K8tLMlBAvrq9HWCBCSC0um4RpRX/ouNqwY+IlSXfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000696;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2fBxaovEi814/Ym/B5naYkuJmcGCc3cTNDHRoSQCmQI=;
	b=XOX3F4HHCBC/AhxTE9BPehbAu4qV5EXqq4DvAXp2+0J+QbcW7Ug4gcqq5wL1NK+g6pmK
	 VcW0ERYz3vj1zDVxMCr4JUNiiXYOtd/yrDlSeSybL7rVj4ILcpjp3iKp/CzQf4W1ADTSf
	 6DZiOH0GoIwZsxxl04wmUnX4Au8dsr88xOOtRH2swpYG8Nk2Czei2uGNxpivSd51jpIU/
	 +1KKXhpTo7TsFCQdm0T0STzUTh0pQIm2GU6Tlkv7SaRz4xAJFvdl6e0Y9Y7uIGoT94pIZ
	 wwlDxmeSfgHjjCSpDkIoNu/HWy8xMv1ZYMaNVW6ud9PAlrH8OeHZMEGxfbvINdLAW4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLdqNSYg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RM1J7N4r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3803D606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3803D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLdqNSYg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RM1J7N4r
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pZUl2019775
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:51:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2fBxaovEi814/Ym/B5naYkuJmcGCc3cTNDHRoSQCmQI=; b=QLdqNSYgKCmZgsuh
	3NsehKZ/STLTjdZvrcAsC5Sgq27/PHeSRM/PK8gAS5eVHLVsIcQ+jdw4PbS7QezQ
	euEsW+IxNeIA+ZbTcMXd9u9KvMWFz5DOuz4exPV1+C9s+bYuerTgGGEsFQyg6ekc
	dmzyY9hOzKwESOjYYuXIgm1q8vRSVubbr3PAGK/Cs0ZMGGb82c/bD+As6fk85vLQ
	B4tdP/euJokEGJhoF3HqcjyrL792iKfu/mYZiFqsmHsAEt99lNqMCDJ6+iQIfVre
	8sSSpi9FvH+X+awLKVd/LnwIVi0hjHr2wQDKoknd+p4Ul5e2ZmjmXWoXPz5Poc+s
	BbhFjQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1uqx8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:51:35 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495a4540f2so4335485a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000694; x=1797605494; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2fBxaovEi814/Ym/B5naYkuJmcGCc3cTNDHRoSQCmQI=;
        b=RM1J7N4ry9sF3nXxgWw1VNraUTR6txpziLO8RpTHhy1EV6FUqT/NC/tKfQrdqAgRTM
         klLEah8lHjcj1lxbZm4K7WRiH+bo0W/a4T0266Xp5JlUxEE59sdq1LtgEdKFFpbvRKNK
         IrCgcBavZJZ51PVlDfhXYdEDlssmOhAENOj6OO0Vo5hKEiKahIhlAycnDjvtLLG4fB9s
         HPftRx9cXK7jTRG/9ztvgrIxMOFYpTPfwTH+PnSApGaK+Z/73LEmEWuVbjLU0yPon6uT
         lttUflyBoAKYQL2Ekt1evUuhK/vhgchwSCCEBvXA5h9Qo5V5mnNVGpw8i0L3kwK97rlD
         HxlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000694; x=1797605494;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2fBxaovEi814/Ym/B5naYkuJmcGCc3cTNDHRoSQCmQI=;
        b=ZGQys2nz4zqXXLQ14OuWtZmDwU4EhbfgUe5daL1uzZJHC1mkzqYpYaTBivladi5QLq
         HW6AZ131PRIoLBEf7SEQgWEWN5d/sw+arNRDjiKvhvCQfrwn9IImgqNFo9f9/SsXrQu1
         LLHiun+xLiM1ag9yovlZiOlTDE8Nxa16lDhnNuKyce+eUrFnhPdgcBfGB+kq8SJPZ0jk
         GIxGcpFSqDt/HYf986AJTdSJoZ23d5Ugr72garSvXUjXrSAN0+UwU4WzddiXp3krwX2+
         XvEmyKyGNPJAP43KyeocBqpyKouDdGnUcGoDvVkPqVvOkOweMa68BCpiWd/dq3JEOUoW
         ojUQ==
X-Forwarded-Encrypted: i=1; AL+hErEBsIfSK2yl3uYdus4v9bfVgwkXcE3bv7bUCXhdhsuTLDjVTxOoLWOspX7f7sczKSZmhYXkNiCvNGHJ/UxB@vger.kernel.org
X-Gm-Message-State: APuU4Z+QFfj+WzFaU9CkMsiJ3khsWkuHhgYl28S0nFMsHPHF9QzwRYuu
	kKQqAO1cohs/ZYEUUmVKh6DO03EiJWoeHEN6gLMfwTLInVAMRyGwROS4Ytu24M439ZuIL3kd/MK
	JTXfysgKrU5vcbpZsQqSThA7d+qbJzSkUvvaC6RPErqPgJx2J3IvZZ5hOlP5RUat3J2pCvqI5nJ
	cd
X-Gm-Gg: AZFdTZdARVhFYxI6zHECM1kvDH7brZyhMt3Hzf8Yh8X7dwGL3Md7PU7ydsk7hJx8CmB
	QsQSRSV6dK/eKLbapjZBinbQUb+CQpfxTiRKqVGCfnP5iCpbMyNg786gXIP2OsbApH0kXSi0q7z
	I3FOZHOX4aAcydY2mTp9NmlVjqExSo70rvUG0nBhfncdH1l22fb4LbpOM5G5EIF40wid7T9ZsHp
	Bc9jqoGHOlJ+Qxdt1CiTFa5nyGRUTs5zoV4BbnSaYslnlrE/iwqd66QrUZ3BJGTjl7W0Mj09ZVu
	Ek/SeaYtl69jsoDJwWKjq3jCDeNvR4IvEbNpnkEp0RS7n2B3BKCYAgNARvjNCrIQLUb6uzgeC4G
	aC79baaz5fHOpSknU1J75z0SpAluOO4yBBRGJ10aGtvAC6sleU0Q5419FUQBhg4lImsXS6OA=
X-Received: by 2002:a05:620a:3f8e:b0:94a:b964:11c3 with SMTP id af79cd13be357-94ae6f2b719mr356616685a.6.1797000694335;
        Fri, 11 Dec 2026 06:51:34 -0800 (PST)
X-Received: by 2002:a05:620a:3f8e:b0:94a:b964:11c3 with SMTP id af79cd13be357-94ae6f2b719mr356611185a.6.1797000693823;
        Fri, 11 Dec 2026 06:51:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15fda2fedsm840663a12.7.2026.12.11.06.51.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:51:33 -0800 (PST)
Message-ID: <f2362350-cead-4289-9a6a-80a1392c5ada@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:51:29 +0100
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
Subject: Re: [PATCH v3 01/12] regulator: dt-bindings: qcom,usb-vbus-regulator:
 Add pmi8998 and pm660
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Markus Rathgeb <maggu2810@mailbox.org>, Rob Herring <robh@kernel.org>,
        Robin Snyders <robin@snyders.xyz>, Sebastian Reichel <sre@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261121-pmi8998-vbus-v3-0-91ba2e61a877@ixit.cz>
 <20261121-pmi8998-vbus-v3-1-91ba2e61a877@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261121-pmi8998-vbus-v3-1-91ba2e61a877@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfXy01QFC2Hw0Rl
 LRccEq+937CthcDG/X03GdTDeJ7PRqRP2cQAwaVKIDIINHY2jrcs9oNQSAyuKe97VLBFZKhqxG/
 Dr7PiJarmD4A74cbFCYnUFFSGd4Q/P/ZC9PrL4vcKuXtcAP15XkEEOw8mBt5UYNQNzsD4wQopO7
 TRc1fv3hYjTNbX/8pBZjUvv8TdXekI+9UKiu7NTiEJIQsLAhw+oGewdT77snYg38ZshJsVkx6H/
 un0mIE6hg8VoHjFH3AMFrlmgJrwovrs/GbTuNhQHmNOqNBn8Mg1pTgvD81cwXRTKyEMndqcPDV8
 jiIIwrYXuK6bVzWszn/d86RVltAVvm5VwZBOWODKtwxE02nhqESJp+eEn9L2mpYWImvJ1zWFlIk
 PNF11j3CZqAO6Tk8uornPGG/ENurWmr3cYkt6SAw87eQtDQ4bvvNWuw8eW6RySE7LEFln9nAL32
 m5/vusT6vPE7127A1hQ==
X-Proofpoint-GUID: qiGlVc7TZQ1PjhxH0NcOe_RbSZ3dI4oN
X-Proofpoint-ORIG-GUID: qiGlVc7TZQ1PjhxH0NcOe_RbSZ3dI4oN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfXxx05abY9uAih
 U6fdhJ7w6/k38ER5gWPjUcrzBS8hBN6KX2pPVSfXXHeXCItPBktAi00jXfp7xjAH7yCRn0Ul1+K
 nJblCfuXXoo7tQK8tzpy7o6OxINvdFc=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c0df7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=COk6AnOGAAAA:8 a=gOHhlT8vcA56tdrtdkkA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110059

On 11/21/26 11:37 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The VBUS register block on the PMI8998 and PM660 PMIC shares the design.
> Define corresponding compatible string, having the
> qcom,pmi8998-vbus-reg as a fallback.
> 
> As a part of the definition properly define existing chips using
> min/max/multipleOf properties.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  .../regulator/qcom,usb-vbus-regulator.yaml         | 56 ++++++++++++++++++++--
>  1 file changed, 52 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml b/Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml
> index 024b34d0eb1a6..7e984ab9a1474 100644
> --- a/Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml
> +++ b/Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml
> @@ -9,35 +9,38 @@ title: The Qualcomm PMIC VBUS output regulator driver
>  maintainers:
>    - Wesley Cheng <quic_wcheng@quicinc.com>
>  
>  description: |
>    This regulator driver controls the VBUS output by the Qualcomm PMIC.  This
>    regulator will be enabled in situations where the device is required to
>    provide power to the connected peripheral.
>  
> -  The pm8150b variant uses an OTG current-limit selector, supporting limits
> -  of 500 mA, 1000 mA, 1500 mA, 2000 mA, 2500 mA and 3000 mA.
> +  The pm8150b and pmi8998 variant uses an OTG current-limit selector.
>  
>    The pm4125 variant uses a different register layout with a 2-bit VBOOST
> -  voltage selector supporting output voltages of 4.25 V, 4.5 V, 4.75 V
> -  and 5.0 V.
> +  voltage selector.
>  
>  properties:
>    compatible:
>      oneOf:
>        - enum:
>            - qcom,pm8150b-vbus-reg
>            - qcom,pm4125-vbus-reg
> +          - qcom,pmi8998-vbus-reg
>        - items:
>            - enum:
>                - qcom,pm6150-vbus-reg
>                - qcom,pm7250b-vbus-reg
>                - qcom,pmi632-vbus-reg
>            - const: qcom,pm8150b-vbus-reg
> +      - items:
> +          - enum:
> +              - qcom,pm660-vbus-reg
> +          - const: qcom,pmi8998-vbus-reg

PM660 has some more features and lacks the FLASH_MITIGATION register
that is found on pmi8998. But I guess it's merged now and the removal
is not that big of a deal since we'll probably lean on some phandle
reference to the flash-led controller to use it

Konrad
