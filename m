Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419571;
	b=eLg2Wt9z6IQNqlDnjEWKfhfo+gRJCD7zORND/yetTHPso6UUI3v8HDDs8EE219SzWCce
	 Ke3AJ0Drto+PjWdAnTXPYi0Lvu4Put+p7BXRzcccZ6UbbZecyYyy5/wNJnBwWIFjXrssk
	 zlz4EiJ6vPuVztY0MiHNVMuE7it9b+NKFZfu9cFpDKw4vrGzXwdYaeqA+mmFo6KYF9VaB
	 RdZFqDmtIPtQnof7qViXXpMilh46cLB88hZ8RNdnxqs8cIOYP1FreBLxrNKhd3gdiv/OV
	 ZKwiYfzW05+XC5d4NDCvoTxBLv2kQibAJZOPfmAL9XQvxb2QVVgWmC/HXlPSk2CnfVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EN1XBdqaSiA+80OFkEsrJQb+126hbwuiyvofR9PNCsU=;
	b=37wHnNk+vd9HowtE5BcXg9T2tfrxWf1CSK7xcln0dI7KA0abUhQadutiJAiKYNzFjQuL
	 jlTIZfYk0Fsevsu5RgkPnlF47p65iEyNddyvWDD5QSMWc7UhS14U3MVtpUYdV5iluS7ou
	 +oqDDeHfgPfsoW9myNmszPlMtcSBGWNyz3oxyaHrrTYMIWCg4VDwwt9gK90N/GpUhqy7E
	 CKfzJsH7zsl/qYSsZClpsz4uyCrW0E6GAiWFWowPSGwxiT6nnsWCxTtf4KYwHLoP7ZWM5
	 GvGtSiT5L0PYGUI8FPk+DPTqWPUS8ei14uYebr+NDxBAXg/Vr0jswrSmhHosrTMWR4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H4fOdToU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dIjmu68a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6B4606A329
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B6B4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H4fOdToU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dIjmu68a
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGAxsYE019547
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:12:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EN1XBdqaSiA+80OFkEsrJQb+126hbwuiyvofR9PNCsU=; b=H4fOdToUckDXN9PZ
	bk2JJKVLdf8pLjHIWXQXWP/IBJtwwgsEk6gW4MSciMxzZysQ3K4zyMGIa2tCAw6I
	5R34cYvkkUyewpT3sokBp7egQQZTTVfFDSzT0xf1Ito3LENJ/ppcmSXblItYay9h
	MQFyzzqmuwQdGmMHvoch0O65NxinAsdOsbUlSIrZzHbus+C3mC6LunJaq6EPtI0C
	fZ00ejH2jX3/4cawfzF0k9vAI5Uf4LoLlj4jFY01M3Vtj2GKjVLh2jSr+2Eo1lJQ
	xvtN2naidTWOzDR6MkkeZGRvfmHZ2+I8Hs/myfnln2R1l+ixovQoimvvObexbf4c
	zVqQDw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsr2a5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:12:49 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so2492991cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419569; x=1798024369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EN1XBdqaSiA+80OFkEsrJQb+126hbwuiyvofR9PNCsU=;
        b=dIjmu68ax6fpF1foJVHsZPKVJCibiwI6emxGz++91pSjn+bKdUI1IVAe5UiJ7o5oUj
         /g1C6zqdQclwaGpV37xbA0TMUfnxTEOcTzvNajJbqk6Fu6PqrM0UjClNgTddlt2lyvs/
         qtZQSAlofbZkiATChFoDm1+Eb9XOjdR9tVd7PN1wEYw4nThh2ixcjbCprsSlGmc5ozTq
         AKifs46S565XrueJjLc3zBJGvnRyK0GLOqNbSCDD77ee+rUQOYHIwuYdQcjod0TnjAkI
         V8xHevWV+WlCxl/UUr44foQpBXeMsfX+usZcy7qHzR0K1xvm6Eo0tagd9XmZ1U9ysXvW
         Fdow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419569; x=1798024369;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EN1XBdqaSiA+80OFkEsrJQb+126hbwuiyvofR9PNCsU=;
        b=myfp1inB8A73KycKWOnIsEfu0C92zjU+TZkFhpy/XeWDohWSol1oh10ePQbSJuV8t9
         idO2rUbisNBEvqpx9rVe35NQ50QZAluoEBZHUzwnMtPthQaOBENF8dB6DXj9HzRpIkv5
         FJU156w0JD3WFkivx618o6v5qjL9OP6Ya3gixe16jJhxFMU8mjyNB0HNdyZBLjxQWw3B
         yZrHimAYyzJn/mDtzXjP8d3kKk3+F5N8cDo/mXJHhspdAm0IwO78Tza1Li6JH/jhjCF0
         BjUfsmjiTF6bgTr//vD3YZ9+MP+uxz0wlMJevIQX3lK7x9ac3+kJOi4l10lV1gx3GR/U
         AqqA==
X-Gm-Message-State: AB4q+uHPgOBqehBxsUa6GOOEfUHiFYMSOEuIFtJPWdfgZrS/dEGzMUpn
	1RxWqZIzWfEoXlgBeu3F7blEMaVqoOx91dmbERLEyfogIALK1VVOJ3bATvecb1hAbivKRBCp7Nw
	Ryzgiq9uFwFFenGmSYup68jgENvW6arD3xHiN5BGXwlQSo6NeVCbrWMHAQ8wsTKrgW2Go
X-Gm-Gg: AZFdTZc84VaBuZiElwwZqPwl51F9wrzFSC4KQKB4HJd5b6V+dQdYuQAmE3OAhwLNYoa
	xk3NVG8n5HPKiSp5ldXYNMKBas5zVyzN+ll3m7z57BLPPiSrDUyz6rl8GXAT4+7zyjctf2JdL6m
	XJKmytpnF1mrNP0QF4DYMpHbtziZ4Jx9AxeTTLdxvqywAtssK3zNbVytUyv5ZReqbTuX+4HXoA5
	rfXx53nohVe/EeV27ji9C+/vV0PGS1JlqrYrACPw0VRS+XUXBizYHYY4bpY3JTJGBwl92D+tvIV
	TcjzQ5H0WKFjhVHvV0IPqnlVaTGZLeXpoduWdS7WOXR168QSqEkyp3rNbMRzrXh7Y/LfOoM1ErR
	NbR3ShRdqbuSzTpkVnZZSq5kL6MrAgMArljdDuil8RvRq5TBHjFsGpjKVwkR3mCVrUeQNZEQdpA
	384lvIEA==
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr39640671cf.3.1797419568689;
        Wed, 16 Dec 2026 03:12:48 -0800 (PST)
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr39640271cf.3.1797419568125;
        Wed, 16 Dec 2026 03:12:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ece8acsm68790666b.49.2026.12.16.03.12.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:12:47 -0800 (PST)
Message-ID: <001391c7-fa83-42b4-bcda-7ac44a633e61@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:12:46 +0100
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
Subject: Re: [PATCH v2 6/6] arm64: dts: qcom: sm8550-xiaomi-ishtar: Drop the
 splash region comment
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261215-upstream-ishtar-dts-fixes-v2-0-a5883c2ebbc4@gmail.com>
 <20261215-upstream-ishtar-dts-fixes-v2-6-a5883c2ebbc4@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-upstream-ishtar-dts-fixes-v2-6-a5883c2ebbc4@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b227231 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ScJsT_1EkTnALdG0PkQA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: ioRTzftk4o6WJRkJLqD4qXRBm5SVZ2Ir
X-Proofpoint-ORIG-GUID: ioRTzftk4o6WJRkJLqD4qXRBm5SVZ2Ir
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX1j1Pf59N2Rxg
 8eja3fWkpD7Xf1EzUQUsY9mEJlyoLWiDez8xubxAmi53C78CxbG6f1ayRbiimOPRhbjbl+Az5bj
 Jtt1pd2DVb/9WePqqCIGpDl+irIJfjcusBkMgoLiA8S+YYhSAAHC/Lnvq8BxgrukXsCcPpTe2bq
 9uFbY2Q9WGV0ENzm+MODcrmm7b7ArRhfcBXFcMcbFckR6iUIP/jAj+uK4VJRWAPxYxEMEY0ua0p
 EkRqG7lM+UW5eDrC2RTIto9Y/2+un0XVjQcn1p4AuVNt7e9T+ZMsCC+19O8nVER0iCa3c5kQ1hQ
 InCzpdltchLDLh2QpQeIZTx20GwgWdh7Qq9DiS6raZG2tEnRYf6G9WUqpZxCsg8vrE9121TpTvX
 w4YkTlmU4wNkgew0XaAJxFM2dlMcSUEifjZCxgD2CrE7XUlNJld+JYt0Cp2D2NdBqwV7DQ9WcK0
 pETv0b9chOzyF0MZerA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX9D0EHZzcJ41I
 Ix4V4vGtkaHoi6H8iJlX8Uo12Yxv8S0miklmMMovnS14LfZfzKewsyB8hZ4JzA74qMDh7ms74rq
 Egz19rLK7IyO3f+TdTzia9VD8TM//ZY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160044

On 12/15/26 6:16 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> Drop a comment that asks for the splash memory region to be named
> "splash_region", which its node name is not and does not need to be.
> 
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
