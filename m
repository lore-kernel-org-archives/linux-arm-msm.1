Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348371;
	b=VUdd4/EXYa0PYpT1zsoaDqvCYLEPy1jvwyxL/Kn3iAbxdgiwJ9HJLKQlAfjj5y8XDTuo
	 A4XjTa7d0nHaPOMQ0UfcqWoGAWYMuFS+HiK5uovbjqnxG027HOms9WjBrITjHZC90uamp
	 34u61nU2U2eYP7tpiO5KBP/ty/i/J3Ccj2eyhppPxVHHkb3tvavGnDZvD/n4j+FHPL/qb
	 ivEbBjcTDjAPHvy5zfLT58lVhLF3Buod1ZrrG+EpnNvhu8e0cPyDIEzaFqGlLtcacPk4q
	 G4y72MqSGSRmO+4hQMd8NKpUXnMMTeBIK+WYvPXjusXVWuXHj9o01Cd/njledLiEThA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348371;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
	b=fsvAYsUH2kDDU5D10SfUrgBg7CyGMydD9ToEzCE3AqS5rUsPcvo2aei6LGxEHfQmdjNk
	 hETpC3CCAPITgb17H1gl3db01BRETNHksUWJq4eqrrNwJzoFGIlq4is3Ri9MPcG/1N5jz
	 vgq7cezXzQ/Kw8Y4Qkt8KbmSwKN64W6BFaX5NA2qme9khFUYHrNcZBhJIltSlB2c7Waam
	 K8c52MPJFnhnJSfopExydjFan7Pl19vu2Iq9bd1mcC2to/ObWchHILPsCd+/vvurtdq+I
	 9ZpmvPAkSbnXOJmj5kMYeCFVs6NBS0GvgEWfLZ60SoIrSwysSWHK3gzz2zwEAexzkUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYuZIYXm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IT2wqEZF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B35606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B35606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYuZIYXm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IT2wqEZF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD24Q42573055
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:26:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=; b=lYuZIYXm9bGTCUL2
	lCTMbMFgPFDfv+rBxtvp5lOsSC8arSgFru2iqa98ZO275Nd+zy093A1aXttenzm0
	EuzhTSBOIMZh0hqrBJIU5ALAirHC2JSXqsQOOWyLCHKStZT6sgHcrZd+962+lgPE
	rgCQVOCpgxgU4zoScQqTh/T2rUnaYrO6ktgL5+3is009Ws1itQUkQZtpEoQCOgrs
	kbj1kFqYr2ZPesVi9Ml3MK8Wq/QHIWZ/vAXK/w8A9uvp094PUW141MG2363u7jcw
	nVI0kJETjDJ2FgPvWWH31yhUIk5yTGrbMaGyn/dwY3wXMcbGBO298A/cL6Vzla2/
	v1KOLQ==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy42mxt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:26:09 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862bfe16ce1so48654a34.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797348368; x=1797953168; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
        b=IT2wqEZFTHGmYmvu/G1GpGlIxlQ6K8xCRuoQdhgO5pQQwFu3kKL7BkOssG5+yt1rZE
         4iTm+TpeIE491Z3MYY6Br3FDFla7WHLYWmsP9cPxUdduLTXahq95NZDwNUlW8OVagC7p
         sNN60fGHc/gmihPf3MmpVlRALbfmvqb8GOQq1HWEWduYM91odpmO36Y3FhOjtQRFef3+
         94pOxOvofaycY0EUCmSx8cvvtlPHPj03R0miaI9mCCKi5+pxVTmeg9uRaUM0ry61MtXK
         rSgUxpqHqqhHthE8UXfBHl8Qs1SsSEwN8JeI3ZpN96BVLnMyomHpiZqgpFmWUmSuNsd2
         eKRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348368; x=1797953168;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
        b=oDA+9EuQpS1mr38x/VKUU+m/BuL8PoeEXoOHPwhXGxPCUC6k9vPDZOb8U4Q0jIbS3u
         F+XFt/dHG+8q5qMwWMFb0zcGT/eNDNYLmFpjG+kqE8UHQz9Hrb+UsM5rGU21eh5W2zD8
         CG3vC4bj9g3U8ngZ8QANsZkLZGnVeHPp27qaZ9VgIQqZFO1JsAmy+Ese/O4IojnJ0rhE
         Mdw3sEwePxoDxImoYS5SQY/I4gMzqJfKRs/uajW655MXbCg4FGzLP7n7YC8TU52YvWTF
         dw7Vp5UJWI6xJ7t+e5xpEGm9Y8DmMgBAuJva4qq3tYRh8uQjkaZ4z2AFHODE1fxn3sP5
         CFtg==
X-Gm-Message-State: AB4q+uGSSu4JrU56WNDoYzB9UN4eoxPgkAbSvvaQf7/DicSLFGECRUwE
	7kggPh6oAb2JUf0f1HXC58WIUDpayejS3YTX23XNBAZXIrTndRqExdTSpnClD5pG1+cu4OlaI5j
	/+ErJBcXq17lyjrna8o9SXmSgPKMrppwUj5u0DMfMqrU6JKkljSaliRyO4JZ7XK2cUm48
X-Gm-Gg: AZFdTZfBF2Q3A4SZAYNML51fDc040/E6ay5gbq1xpSmtN6qRjQNSKF7q+9WzyAOO416
	A6vWRV7CqrJWUxKO/BPr/hC6vMM07t9daIFHXnfdWFzqgB9pdKifzx4h35EowwQALGyD2ZqlGO+
	D653VYp1Cy1LdZowIDRYPMjH8JaHQc3q4zrQeWRXiITMNk5ydQ6U2U4OCg5oLO8Iluzt+xS17+m
	NOnzKDiID4AdOBK+/UErV8EOlhYie7oNxwmrcVAQO5B9VoWf1QHMW5JKJcJIfqxxUAbYjQq/NG/
	pbQS+qSf+euP/X+m1fZfPKBTlNq1scpua7pkuV5EDGHjlyH2ddOUTy89YNwJvPNqpAQY56tFbqM
	eJJ9ey6CWIq1ih8HzVwmJWEXg3ZKmc9VzMC807LtfefaUT42515TNwj7Lo3nmu9hQf4hmgmc=
X-Received: by 2002:a05:6830:67c8:b0:805:98ae:2160 with SMTP id 46e09a7af769-8657412ce6fmr3681152a34.2.1797348368084;
        Tue, 15 Dec 2026 07:26:08 -0800 (PST)
X-Received: by 2002:a05:6830:67c8:b0:805:98ae:2160 with SMTP id 46e09a7af769-8657412ce6fmr3681086a34.2.1797348367550;
        Tue, 15 Dec 2026 07:26:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d477fsm72529466b.72.2026.12.15.07.26.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:26:06 -0800 (PST)
Message-ID: <6a648dee-560b-4a37-b45b-8fdb6351f562@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:26:02 +0100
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
Subject: Re: [PATCH v2 13/17] arm64: dts: qcom: hawi: Add GPU cooling
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-13-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-13-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b215c11 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=3W1yRxDTcY_M_aWfLUwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-ORIG-GUID: em4PxUMZga_bbOhJhtS-0cm-jzjtsVJ0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX0i+t+DuVwH8/
 vcX4BB2jboivVARjhmNwJVNSXiF5fetJDQkF0ju9AMf+kWCn6aOZBXiF0p2KjT73ixKOdPG9VQ/
 bfCPI+shDNg7gk+3/01TCzfaWYvAhoW5kD0SIqBpjtIh4kAuUZVDRhe62upCvOFQXuxAdQ/CE+s
 0JYgNdHsFndbirBOE/upVhVaGuDHZizJBdEAxO1d5djOyLJnv66xDgfPc9Zegb0An+Ip+KYFRmp
 pnsQV5fpTrNq6hzWbU3XqUWZGsX/xa+rYfDaTcNLhYzMeJeaLnnHrl7riXBk12lr7RFKBnmJvAm
 twGSJM1Q+CNJjKaqz6lVQ2zvS5krltwPITyKdbAabwPXeSSMdug82PLe4v8vqwsL0u1eFhD2Pqe
 twQ2Gwb+jxITky5ceRX5+cMbKfTErfLI4mATgDNuXmYUYDlHGVciV4maQ45TPCR+0ejDvOMt8L2
 Ji0MaDlEPvOCOzAA+FA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX3H/2rFVVCT+y
 5x1MkfiZRlvNdMBKGoRxYhnyytt7IHRrhBK7/fxcAmyE4o60mm9ECOcGugU+joMDBY/5cN3Brqr
 /p+zU6UsEIxVC4NyT1djMwqH1DHrzTU=
X-Proofpoint-GUID: em4PxUMZga_bbOhJhtS-0cm-jzjtsVJ0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150061

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Haritha S K <haritha.k@oss.qualcomm.com>
> 
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.
> 
> Set up GPU cooling by throttling the GPU speed
> when reaching 105°C.
> 
> Introduce a passive polling delay to ensure more than one "passive"
> thermal point is considered when throttling the GPU thermal zones.
> 
> Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
