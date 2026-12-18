Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606794;
	b=L88a61xfC2jG4g4fZEOdHlbn53RV0PyUSqu2Z/LxYrl0Gi3lS6pY/pfzxrXjwtEnA1YW
	 +xNYJsFTKNgR0AE7lDkDAd0aMis9L5lsyXLw72987PuceDtiHVAmCce0qNRp8vVeiQOoo
	 TbC5nBgcSe8S55QodW3gcyKg0oCDAqoKG0HLYWZH9fStaMaPvixFihfLqqJZ+yKnNrfvy
	 ob6q0ImNNBkvxrDMq1VH/1k5rnaJ5OMsEZfQRM3TSLylNG7j4ElbeXXJMnXWsQyLNGVao
	 dhZ7z6/3a9c8ntepxBSo5f9nrsLWJ6ZzGpM95bi0B9wRgTlDmIxzFP9aCcbPTZajEYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606794;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UKa8kWxdR/pxlJFmPjd/DN5C1nDDRpR546yaTNuiFuA=;
	b=R7p3obXsBy4jU14ymLbyFo77Oy8lHWt9Zjbs/NXKMvJAFGGHZjMJA63UuDwPxdavvPrk
	 fQqPHhk9itJNxUzH5FoRhqD4bDdVRIRyWDvjC/K2w2zYAcP7ZT4uqfVugHCZ8A54dVotq
	 4kS1NhUA//EXH4Ia9HNHuv4ArCmMpt2PhX+2xaDUj/W59lrVruNwpa7bUA59vBPyBWBHR
	 DSjMjhlGQov3gNd0ZGkVETSC+iGcDx/R1wk7kMQAhq6Eoy/SBnshoVj97dT+ONHhaM85U
	 opWBcVi0V4FZ4W2K31P9k2UnYVEtSob70OKp0vZCIcPQBUxptkI01sQ14cA2DjWy/jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="CZjuyx/e";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fC2Wu7dT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6CD60A6F4A
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6CD60A6F4A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CZjuyx/e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fC2Wu7dT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEcENP000660
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:13:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UKa8kWxdR/pxlJFmPjd/DN5C1nDDRpR546yaTNuiFuA=; b=CZjuyx/eL5tkxX/P
	TsGwg1vLweLP255IQxYtKJya6J6UNt76hyDKP8UhITRa7bhgGuvnXB64WLZkdXhi
	8C+fiHDLD7nykfPuayjdBdfFbWkFh2DqzBiyUIDIYdyssog+1PnASLv2icf7SklE
	NoajOMafag77J+wQQ6cQ570dkbB2P/dNubTpQHHUXr37PB8416oyVGhBSlPws79d
	ctfNSOJ+y03/D9xR+kGxquUZPgaFgHdUho8htH1+RfNpvpVR7AxwNmULIlmBXB7t
	53IcIIXFIBzF9R3L4gneiId201aWwhcP4xytBxsgmkloA8qIEberoGxiae3fvFI9
	suZOyQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anggpp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:13:13 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-73a1cf1638fso53624137.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:13:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797606792; x=1798211592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UKa8kWxdR/pxlJFmPjd/DN5C1nDDRpR546yaTNuiFuA=;
        b=fC2Wu7dTbq/Wh4TGyRuRutn1R92TGebAoOSgzcNwrHD+wTefoYJHDR/RiBZqCyZ2zy
         Fl1Q7ZpzVKSMEhTvKPrHl7YXv9+Ufy+RIt+y+3511Oa47wJOLie3p6SeWueN9qAwKVUS
         hlinVuyB+kDd9L/8BgFbPx0kOyxkkJMfP2vlCwqJ4SfKrTXE33pnHGYA8Tbt3nKB3dbD
         6SND0g/CIAUdG8wHwyDROn1hv5JaJ7rqi/ze+3uUGtAHoH+VQPOhycKx+fCFHl+7QPhM
         0F1dm4ht7JgMXWOFYEY5Mz7Zcba8gAVjfewzJ0Hd0SkHCx/UiqxDjUxSi8ECU4H3PKy4
         3Ugg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606792; x=1798211592;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UKa8kWxdR/pxlJFmPjd/DN5C1nDDRpR546yaTNuiFuA=;
        b=YhVDkVIhH/lR03HjwKeYOs2vfVK8ygNfNTzc8u/KifzWHL7ZKA2dlpWdtW/DDsg30l
         Io/fhcXqaOdMqXZZ+IRHtnTf1yGoccJVYjoptnkQkV6iRVpDFYl9IggWDN6xSwYKtHH/
         EmRpjSZAA2x9acU6e4A32tNlmNgPEOwG8vUHHxqEYkDnC0tQo8BLhbVrt76NilOPRjA3
         oggqYSSlIMspMGzwaiXgIbDlKneAlfsoPKR0JmyH4PCREhwN92tmA0TWhG4GcRRQiU7n
         IAPm29goKwQgTcXIsFzjDjhVKH5b0m9aobmTAxDu+amUOUW+emw7nYBBgdyZBs73khJi
         O5CQ==
X-Gm-Message-State: AB4q+uFhOOKh5deL8dQv7YP+vK56SiKLX9mvhB4zloSCIWsfT++UaoIr
	9oBnx9U28z8CSHqRJmi0xs9h7UP+F/HcyQQTwBEUkCfwb9qyFCPiOoV962hxLOwQ14N11jQOmKA
	GKCYhJRMR5loJs9rcGYfAj3TuXBYCEMkqLUPSpBXpv7LHZMIMFJ6CY0IqQO1JhxZwui7Z
X-Gm-Gg: AZFdTZc4noT2ua9H9KYR/iGTDgHteTKzbxCUEAVOaHMqkLPaw5eFQGjNOKi+KNb7F2D
	W/cZuJyAov+/usvAfW2xrP1kelZNSdLITpJwQ1GfSxyAkyBMqq5pzdrwiSqdgSA62KtQTDifxGU
	/FVyC547U+M95xwB69Kr45da9byI36NGYjl2394MNkICuAaqA2aw7k0huXd7/2BbtSLbUh0dfyy
	bmldTanSpAvMcdTBq1dKImAN+DB86QpH3UIh9cPCMrBPy0FL1rakfSEzU6JMNOKUbB343XztpMO
	QAueIxxCJKyKlv8xRB0ZH0zr7niT3F7Bsrv7AmgqlrVTdPMfDF3ozJBO46FluOkVZ+ztTtXlXY8
	4/GXO226ynlk+0MbH4OXScghy3NnL6J+rKEUV/RAd9HcdzBi24HV/vFvADc+W2dV8QjB00kGDpn
	GH+6ND/w==
X-Received: by 2002:a05:6122:e26a:b0:5f1:d06a:aa8f with SMTP id 71dfb90a1353d-5f1d06aac2dmr625385e0c.5.1797606792387;
        Fri, 18 Dec 2026 07:13:12 -0800 (PST)
X-Received: by 2002:a05:6122:e26a:b0:5f1:d06a:aa8f with SMTP id 71dfb90a1353d-5f1d06aac2dmr625351e0c.5.1797606791960;
        Fri, 18 Dec 2026 07:13:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3a90sm268722466b.67.2026.12.18.07.13.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:13:11 -0800 (PST)
Message-ID: <7393f54f-2250-4a0c-b614-39e2b7b09e7a@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:13:08 +0100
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
Subject: Re: [PATCH 1/4] arm64: dts: qcom: sm7325-xiaomi-taoyao: Add SPMI ADC
 channels and thermal nodes
To: Stanislav Zaikin <zstaseg@gmail.com>, devicetree@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, phone-devel@vger.kernel.org
References: <20261214172723.674944-1-zstaseg@gmail.com>
 <20261214172723.674944-2-zstaseg@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214172723.674944-2-zstaseg@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b254d89 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=m3LG-hoi448eENs3Gz0A:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX+IZOFYiQC8+r
 R7Bx2Zg53rddBPRib2PFmgVjZmWstBTkv1Z4/XZ4gvRlb5AgvmwjcRfEfEiF+MgAyfn4jh23K25
 Wgnwo6rMMuh5YV1h49goxWUCH0jRRV+capwEOyxs2Ct+zNyN/4q/XM2FzBpRWfyico1fL5QhUpl
 LKnwvUkSqb3mtawXK85vM4kpd5omRSuRWJ0yNKVDd8n9a1fW+QzOkUFpAkR6xX2BDqz8ks8TlmX
 +96/FH+rBUTgpKu6g4+dqETxqdqs1WobrVA0pvxT2rVgBtED5VKrFHabm+/xekldcGKJCcqy+gG
 ei3R33cQbcVPky7QvY5AWllprsMls0acNGdWD/v0v1M8nbqz5JDxtZBee3xYI5f+p9vJUjUevSL
 UtLTPa72iW+pSkyhiE/jDe4n7sP8yQY75kEwOcLpHhCzg0B3E9sAxT3f5gzvhkBv5mb2H7shers
 inhI/uzJhq2b2NAdd5g==
X-Proofpoint-ORIG-GUID: DlZ2u_UPWbyeBErTyJ6P53NIflHo9M7A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX1I7eVzIyHPl6
 BfV64E1NfbXFPWOmd3LySLdA5r2Lij26MPCAghQAYmrmTiCaJUjWjoKWQ84tD76B6U/oxbESFbE
 HaF8M0P4ctDGfLHvys1a/P8IRw1+XO8=
X-Proofpoint-GUID: DlZ2u_UPWbyeBErTyJ6P53NIflHo9M7A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

On 12/14/26 6:27 PM, Stanislav Zaikin wrote:
> Add the SPMI ADC channels for the PMK8350 and PM7325 PMICs and
> describe the corresponding thermal nodes.
> 
> Signed-off-by: Stanislav Zaikin <zstaseg@gmail.com>
> ---
>  .../boot/dts/qcom/sm7325-xiaomi-taoyao.dts    | 213 ++++++++++++++++++
>  1 file changed, 213 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
> index 2d19101f3a51..b47d3cfcb0f1 100644
> --- a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
> +++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
> @@ -218,6 +218,106 @@ rmtfs_mem: rmtfs@e7d00000 {
>  		};
>  	};
>  
> +	thermal-zones {
> +		cam-flash-thermal {
> +			polling-delay-passive = <0>;

This is the default value, skip = <0>

Konrad
