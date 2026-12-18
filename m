Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594328;
	b=yQu3HA1gLHe5Ak115mrg5qqKq0N6BW3NwdPSeuIBCxAl+vASain+f4L1txZKrkiwKMQ4
	 kYhQ89BPpdvTSPoHQu+uGPuZUQ8TVbeMvblXwKJ0Ea1Dyn5F50umAeV1iZ626mDt5cDGY
	 zWnmIC2cIBvt6WQt3tu0MVaP4zjGqNdI+h+YnO8XxiTi1lrNEtboCLXIE27P7Cuf7Nrl6
	 XBcL31/7IYAb9difIeiAQq/3Eq63bfhrAMipDfMNTYAAH8345VXHwXkBb6c9z2rFTV8+c
	 AF541xM/+eX33Jejcb7A19GvBPoWIFva1mlFyZ1h+8f7CTebBkBLgMLlmRJTkykHxAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594328;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=;
	b=A/iDmbjlVAxyHq6QyVrPCOFKCb4lM9+FsIpMN5CW3YVcGc+L5LIV0EW58pD65swWiyVx
	 7S9vMs7khrBCpIyZ4YHM/75u4NTsx4kcSCAN3nwVn/BQ1igjuDNlR3IxSN93oDHwiDhke
	 qzBkrfiCDnTHjg2LwwH3MwYM3kYwWewKrEeT5DxtnUAJMwEbyumJL3edg9Vjqw8TdYHDl
	 /y1gHgWPgJkFEyQkdKH3rMhuDmRhsxKIQhB2Pn/aV4gmvSa2tjtiAIYtE6F6LcpCAJwaW
	 0pVxZmiTWb4lt29F3R3UgjufQDwtVm3GC+sToE1c3DlMARWBgT8uRNyu4WeBwInmE/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GfnLURZa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VsMwYKIe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A9C606A332
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A9C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GfnLURZa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VsMwYKIe
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg3Y5173439
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:45:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=; b=GfnLURZaOAYdHdLZ
	oaYTMVciUt4JC6xpFzfNZLb6hLJczh5IHf1RoHc+4OWE0tjO44+O5b7/f14zl8l0
	UwH8Dwp0VIe3waraimjeQbrTrQbxjnBJMEEg1lezI0LKqjT+JUlhlF7aickwpDme
	NNDAU3QMMUFWscHV/9skfmRdqvSKsr7Ywx0dvbS6J+KE2bC6xYuPfbkFe5TCIBxQ
	AWhnaty53WcVLOy95pjJf4aSyVSa/FVPfmaRtnYO3n6ShZ1FxAvnKtik9867Z6KJ
	UyGQwGHYuh74BqCILFtnNOkB28wZSIQwTC7HJpyE5ojM17nM72MRZKw5mrJ2Q3Jx
	AzVdDQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vjqw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:45:27 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536540909e5so3765221cf.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:45:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594326; x=1798199126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=;
        b=VsMwYKIeRc99ln5e5glgZav1djpdoqsNOSIb88kgGOXLzJfxGOTLrR8OHExOJgduDw
         tDj73QYdSInAXDpejM9iwLjsovVCXd7u23Lb9m6GIEawGKFkSTTvImLwNgO2tBMz8fux
         dKe4JKwZkOS2WLVdPWe5wutF4ly79ZnxDHdY3TiLh89wh3gNemSLroGQ9auVp54tTwTc
         mPHytqdNOVmNmvlbY6xtcjc6gQXfwBqhR9f4IWEJq3fteWykaV4Eky+/y/g935WB31Qf
         afRdry0W6M6kp1//g/IsEA5kT2qUmiQWRl0F7P21994hLKLQ4ihcIzYsRv93qQC23/BB
         /Hcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594326; x=1798199126;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=;
        b=FBXstTpXHYe86SH29vh0qBGNRnZwziY+N0LX231FqHJLVoWu+rIphCQly05QttBpfB
         Upa9C3gkkqzM3g/vUZi2cqMwqgDgOZ80U6pnw9KnYNf2JTggsgUSB+dco/iqVU6H6fNy
         puoljNpLRS0ElKhW9/9TW9d8HmaQ1h3pQkLVvoEDifQ3pGY2aLliRhQYsAPxdMXbuD2g
         ympiEcjNCxYa64pZ1C221TlRsa3XDi6TukfFFQG6MI2d6joul6n6ndYCcX0eTGH3qzNV
         abHBBwgYER0e/wFxnzKbRDwBbIx04JdvgjWbl3BSuYv19xRHuFcwsgCQkyY9z8kCcm9r
         kVZQ==
X-Forwarded-Encrypted: i=1; AL+hErHqt38GYqp9gMnkR/+VxjlezyUSrgoRvRnJp2ddcIrsVJSajdzwZ2DbHAQq5hAiztpmbd6nV5prLhucOuTK@vger.kernel.org
X-Gm-Message-State: AB4q+uFBCugzwD4ySXl2KuUsraD0NlUedErHgEXd6SLx+01pxjZEm9yr
	4oYVxL49hB4xze5WKj8DE0JsAxaVnAp/VfU51npPF/ZgmPl9vqJXQqsmeCHUvx4497k5RatKkEI
	iBpcDhAATBS4Pi24kuspoLtj+ViyCeoFVsVM8y83AxBsFNNgzgfjqfbTfY17eO/5eYqOh
X-Gm-Gg: AZFdTZdTleMEdcEdKsSTIfZNIJ39/Q5JgEIs++CDvSjTH99EZ8+Nq23HbNsOF0f16Ol
	osSADfUC8QrXbLgtyoP/ndavQtwLEm9St3sr4/NeVUrdk4/bhPoPClwaoYwYjvoP81yWs9DO3qi
	bNnaiqFvPOzGbeAajiuNKmTTaExB5PljG9Py+ZAR9+fCugdEIvPe8KMuQH9y95fkMRSd/g72K+C
	/y/E0DncWUsRM3mkTox4H+VIYOG3Msa7x46gqeXKZuuxaJ2T58ah9FxiK5uXlxE3KoctvyNV7JV
	yGNLlP1Vp/R8YH+jFs3EvQmaBOggN/0Pzrz61si6vCsXIhFlxJYMyNq1cwt/lyvh8THG4FkjEDK
	q20mo7XuxBqVm9yplBvwbCQ5DTZckP685xwiISTMuJSobqZn+/sUO5tKDUQpn/nrnzCy+/p+AhK
	MzRiKvIg==
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr90390531cf.3.1797594326049;
        Fri, 18 Dec 2026 03:45:26 -0800 (PST)
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr90389961cf.3.1797594325451;
        Fri, 18 Dec 2026 03:45:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90741sm260003966b.29.2026.12.18.03.45.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:45:24 -0800 (PST)
Message-ID: <8a5a222c-2998-460c-a604-0cad2376eee7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:45:21 +0100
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
Subject: Re: [PATCH v8 21/23] arm64: dts: qcom: eliza-mtp: Add PM8010 PMICs
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 1oIkv0R1467fc36igK-kao9ZXQHvjJI-
X-Proofpoint-GUID: 1oIkv0R1467fc36igK-kao9ZXQHvjJI-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX4WydRv0cLfyT
 EHToqyU3SV1+vyq63vfadu6ad+xUwTmZJCX00aGodvh+Rx8pZLD/r0tCNnXiYCF+eG4UAFOvNjK
 IEMARlaPVQfx+ccVllLALIJH1UefaUizMWNLI9ZUohzx1JC8QWJi/m6GEAEktNpcfGYU/OzWJOy
 I5/7BkvgxhWTIOEuH/3nzcgtQo8oqHQjojsP+hNi1Nkl4t2HhkybFgYbtD8NbluniDChGtS2DrT
 wdgwUXECNIDm0qgkxAjnNNZ34JwIOM6SRk+ZOXACvt1AnloGtMx6EM6HRX/fEvuNAphCqW8RmCo
 JvQ2WJRkZsu601s23kCCxvvtRbKDKUk//yhJddgei+wk+qsuY/kmGfri2HY6Pp6+/ZccyxR76BM
 On7gazPBm3LDKkqKskqgUnZKiWqJ2GOptlL2qeT0anvKe3mWh838Vs5sOI+E10+/dYDuaLoFfCO
 ws9/xc8nrsxPMjQ8eXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX95jO5XU4cLcT
 mn7b/FIBMn5aa+aT8D6VFFHDQHUzaOJIYjIL0HTqBOoLCNAySQZ//oyMqc624Ik9AgAQ0z0dj8B
 AkDOAnn6+e1aPKAhrdif3WZXXNfyLGE=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251cd7 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=nzNRRroh5qzJuoHScxYA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

On 12/2/26 10:59 AM, Wenmeng Liu wrote:
> The Eliza MTP carries two PM8010 PMICs (IDs "m" and "n") that supply the
> camera rails. Add the pm8010-eliza.dtsi describing both PMICs and their
> thermal zones, and instantiate their RPMh regulators on the MTP.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
