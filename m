Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204886;
	b=FcbiHK1xG0P+nUR7p3X7ObYsIudXZBQC7ua9/qQ0LV4AU9JGtd5zfEPYCPRum+kA8GQ3
	 Q3COJKhrtmOakZn5/tomjA9iiTvJD0UIaGSEI2gBg9e2pW0TiohHUfcDTGsE8sajSRr/r
	 H7pHO5lpZjmiamKa22F65JEr2V3+l/FZVqF7qw79UwjmKKuGqHcHX3Ri+h6mpO4V7CCUE
	 lH/ArBsEUcdzfP0cqyOdtJIG9gGPjOnukiACnl0OlfH2gHZsUQCvdum93ChF/VCZ+Pp03
	 Tma8Uo5bXiQQA7HBmXufIF2LR0DqugLWUA13mHrAN4/rDYOnrZoQQO9uBtFKWa+3Byw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204886;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4//8zPEGhopP2Xd3IfZSGkoQSBknI1YS8TT08UfLHPo=;
	b=dC0p7HTguvFn6mqix3ZYq2wsnZLnIeu3XS2T9cc5nnPeklgfqs6pJmz0wew+YkftpW+D
	 T+abp2ipaer5UxI1zx3SmHFjCUuuZJL7AxkghkAZxhj0IdSvsTxMxwwQFyB00eXv2h5Mv
	 rh7LG44ggXbDrzwLxF5cNYEiX0TfKtGb2yxTsQP3W20vuW/9yFB6ZkMUoA/l8OU7OeT/q
	 bMYR83O9+Z4v81DF7l9fLIXjOORGGgzPk13jMaPoZ0jM+Mvw87HYUuEvzAqBQcWqPo/jG
	 HN1VaTlOcX17si4s8EMc9k+TMSi0te/YfTWWMkkQGXiwMF1Axy/CL7mTF5N7pDIAE7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QCNPJ5fS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W1859ZMv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB93606A325
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 09:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB93606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QCNPJ5fS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W1859ZMv
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p3cI854649
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 09:48:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4//8zPEGhopP2Xd3IfZSGkoQSBknI1YS8TT08UfLHPo=; b=QCNPJ5fSlcWxSfq2
	y98UrRmOX72L8V0jmm3Vx5D5/HgerJO0H+4FBMCX/iTUdEk++qPSQ6eJ7/u1l2ye
	bqdQrovmcb6QHTEtZc+moeGKOqc0Ztz7WB4UhnQy8DtpVRVNAehTItOqF+YiRBnI
	ogvCcW0FmJrZYYpF1Q5GfM4kw1snPCJ7FuYtiDPNJQb3nkc3GmabghxBMy4fI8e/
	EWE18BsJsWgLlcUOKvL2WveSbiSk5tY74l1Gd4Cszz1C61015BUur/XbfG1LX7gZ
	ZI3fP1D/TpfUdbLob8/icZaZEmyn6FPuiJa99ZHxmRVbYX77NfszYkXhkYGmBBZ4
	wjvY+g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyayta-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 09:48:05 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d3ad11f50so18758421cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 01:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204884; x=1796809684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4//8zPEGhopP2Xd3IfZSGkoQSBknI1YS8TT08UfLHPo=;
        b=W1859ZMv6v2eiVelcbNQV+essyu+Kk6eD9o/Of2TDYjhxQ6GioHHqfQuDYOg7YdA9E
         Ujr3qi/TIsTXbbRtajmBMxNk1CKK6TMnuWKiMcsQ+JfIAnxHPn04/58Rc4Fe/7eyI8l3
         KTkOdAKa83t4DLdl2elzec1admpCIwzsqcmf3LgwbtUGjYBAHJLjwVmYr31axho+Igmw
         PO9USnVTU2K0EjGHTtBTuXa0mMhH+IR31CwweDgtGz0gnVqSwulIuXC0OAEneHF6s6JJ
         lVROGvGJe8IZqe33WyOp2yOzbFIkREjd3/gRbJD4QB+pgKvpLgv3J3Z+WMdeNxJj357P
         RenA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204884; x=1796809684;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4//8zPEGhopP2Xd3IfZSGkoQSBknI1YS8TT08UfLHPo=;
        b=16uvMyHdz+xgQ9qJKNdh2bsU4SdNDk0jP/RAa6RUTOYSpgizk5c07Av6ndvRCUFqBv
         uPNlNukQssnWCmFjFxPxmDlagDrncJSB09LALacdsR/85ZCMgLQPbfRGY8wKUJI55t0o
         9rWckbtzwMWXrYHJseWnuK66o2yTB21+ZczslBADfMeT4623NYNOnHFrOcU5TBgKvDQs
         syFAHB7dLcvObhLPzwEA7YlBs9L3Ta9QeaKNhWNKmqBeckwfeJDOOwBafQE8X8Cp0chs
         JCcS3XN3vduMMO7IEChL9v08QxNIiyXXtgGhI4tCD1N8wQXPKWoBGnK0ccjt0PpRQNDD
         /4BA==
X-Forwarded-Encrypted: i=1; AL+hErH8amfq7zv7ZIOUuCUFdnAtuGCDsAvbJq0++ziFGB1KXlyO3uq9Tn5A5qU1MlixGD2K0yFAAM4HD8js/DH+@vger.kernel.org
X-Gm-Message-State: APuU4Z8AbO7wR7i7nw68Au30XI/HLxEro59ed1EGZlrGrTJ9S+cemVsJ
	btFwYkZMi61GIxxppCph3DJoRMqjp6qJ96f75GScGhPEPwINSdHbNtseF1F29Rb9VP6ROOE1Ozs
	paxK+YOZd3wPiRHo0cRoHXDWvdXOnP7OE3dTAKfJnl8nnS/YpXy3gQjXk5I8HC+EIRHuWwzZcew
	qd
X-Gm-Gg: AZFdTZdkRNRYLHp0graT2MQRU+MOtvBNU7NxCI0chwG8nEoTNrPXU8B1pb9dN6cyAbR
	2mH26coKZnNXTxXHqy7ehY/q16xOYVoAnYPR5VYYy9AjqgUFbv9TMlfz37sksJQIBtvdBx4rTkU
	XU2JCfgR5vdlVnlPUYBeVvL1Jh0qlNreBFNXU93nTPbf5Gl9B+vW8Rib/fd3G+DuXS0Eg53mBkw
	g86PKR/LPyPgM7ps877P9jGc8240CwX9AXeoBAJK+701aw10Im7rrcwbdz02cbr8UPw7tDva9uK
	kWdnnj//DsAl5zgw23NLdRrZ4kR9zAv85E4GuJnxuiEngjnjKbiz8EPpm0DBa+sPOa04bBpwRF/
	HnTt2yOJa03kDpgpRfh7t5RAX5SwtRb49C7ltjq+K5NdftVkk1kt4pCiNhmDHJK5xvZy1bw==
X-Received: by 2002:a05:622b:57:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55d76a6b28dmr687969121cf.5.1796204884372;
        Wed, 02 Dec 2026 01:48:04 -0800 (PST)
X-Received: by 2002:a05:622b:57:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55d76a6b28dmr687968571cf.5.1796204883801;
        Wed, 02 Dec 2026 01:48:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1312146666b.10.2026.12.02.01.48.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:48:03 -0800 (PST)
Message-ID: <55372c06-2ad8-41d2-9973-1f0f7dbfbfbc@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:48:00 +0100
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
Subject: Re: [PATCH 2/8] pinctrl: qcom: x1e80100: Add gp_mn pin function
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak
 <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
 <20261201-gp_mn_tlmm_x1e80100-v1-2-28ff4074e09c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-2-28ff4074e09c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fe955 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=zSlStS5uErStvDwK_90A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfXwq3TwCptnAeL
 OYoWTbNe/fpjlOgeLzRiCm7ROwmT42Ks99crCq5a5zJl9MRBPsLVARj353Y04B2j6CDqannMgyV
 Xxgagp258MxR7DHvjxxcwjylrtOjTNA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX60P2BRBMYsFb
 DtWsaCnx03VJnKaqpI+fh5kC5u/RUbiwy1DUZ4OGTP4lg75cilYpNIaxoYep0C7HlXkCf5evKPa
 CBbnCF6icFZwWU+ieFWakS+jeCfKHhwKApk44pkB3HVaHyK57LVq3WkM15OAMFSOyncWlyr1DAq
 NVk6T4ZNMyFFESDdKX50oqvYgf3CbOq/ywDec+v0ngnzmPNO0YfXDXb7QPKO0UYMGXXJQdGyLDs
 MzCFmZbxCafNsxhJBwwKy673DyBnbiBk0AT3uWBbA2MlvoAJZQAsVxg3sANc2OGDOvYkp2lcSkQ
 2WdWHbuWn++/wk4D5RKkHVk0pEVTb62H2QPvgOlJID7y4v7U3r0qVwCjE5xEkq/Wmlj6fvYwHsP
 tR00a87xY0QVqUGot7pzenKPxX9CoDSf9dLUg1U+0zowgmXdP73XjlRpi6TvfAqIBRdO1148wmy
 4p7CbEfuyzE8oBwZy7g==
X-Proofpoint-ORIG-GUID: 8Hc_VhCju5KY3i2a7TvcdagtYFztc679
X-Proofpoint-GUID: 8Hc_VhCju5KY3i2a7TvcdagtYFztc679
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020038

On 12/1/26 6:23 PM, Taniya Das wrote:
> Add the gp_mn pin mux function so the GP M/N clock output can be routed
> to gpio53 (mux selector 3) on the Qualcomm X1E80100 (Hamoa) SoC.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
