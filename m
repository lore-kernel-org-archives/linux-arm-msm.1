Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816876;
	b=awQxSIRmDKJ971A9d3JqpE0Vrtm6YNwrhIYVwaZFERw+QGf84o5aHAeVU4B+ul3MAuxV
	 FDtFGJgRgRcTgI7JhRHHX4HE4hglAevOFgPgeVddOmdhkJFeShV57gjeGDI2iqhfEOsVD
	 v0nwM1APoFa4shDGz1r84BGLvBCM8D7OIAqh1b8uj74goNJDRo3eiC8Lsp65UfDpcS8Sy
	 sgo3UcSRYZlCeZAguwZ5tdkDwhqbFYApALtwpNC075nsoVqqzZCRQgO0o54mz85ixW5OO
	 RbOABLNnMnGb25q5wAc3qeLAffVIufii59VUji53QMosbx2qHovQ3c3n/eqIi/UJtLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=axhMVLxC0PASKyzl+ZYx1BAlTqORexOKfg6B6p9lAI0=;
	b=GF29gQUxXKyxf7xOsqPUgzvJBaBx3j7JHYDdH8jcyX2tXIQswGcjjmJWR9lcy30vUIez
	 hXUZD8Ju02rHaWbD9tgD3SvOPWQpEQYbTqtQZf9zyfq6UxlYYPrFhwNqHt41HOHTRnOz0
	 d9QaRrtz9kZSN6pX9mVvECOcGuAZHekWtQKJl+Ob61jzWMmPtwN/Ov6WefI0uSA0kSRzk
	 X9zv2uqqeiYpQJNpzFqPDlv/EMRdVj9+5DqkT5KUhhcCeCssd9Av0yo2n4wVj9IXmSb8L
	 g85gw65OVoYsLDNNYhUrEjVVMM4AGI49NUAm9WkZo5Mpeo0JVcOBn7Ad24VDo3fmNzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nv1WAwke;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kvKuMPAA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8820606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 11:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8820606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nv1WAwke;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kvKuMPAA
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASnwp2234460
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 11:47:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=axhMVLxC0PASKyzl+ZYx1BAl
	TqORexOKfg6B6p9lAI0=; b=nv1WAwkeYD8Qf5Y9lJm9xqX90ZObL7z9Xd7MSVM6
	xD61k7bUSOGujYmSQV48jU4jPg80N4jVyUtQVWd9pM1U2VLU6mSf6K5p2YUlG42R
	6j08Ej7vIP3u81HhW5VjWs20SuSul2wMds3yEYXaiH48xn2FeyILYkN1BqgIdW0S
	mg5u/bhvforbTZfFYFdrCLbVhqxyQOVxuSBcCbj1JncuY3rfKsFOjr2ccYA7PKoe
	IxyQ8LMxjQtBGpZcvWP2gr4Lbbi1Nh9tN95antTJcydCP4x0ocDH7IDRHljzlCTO
	RC1qBcXx8jv7zm43dmlCv+erb4tox2LEwhpOhj2SGnO6Tg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcj1m1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:47:54 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ba5fccc4aso17141741cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 03:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816874; x=1797421674; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=axhMVLxC0PASKyzl+ZYx1BAlTqORexOKfg6B6p9lAI0=;
        b=kvKuMPAAyJRcramJ6Xr/gchu+2fU4E6hPyjN7b7aHn9UA+FC6Jm0+u6ZeAS8lLx9b3
         BJu/Klbr/Ue+V+vAkBMi16JUD4AP7AXjA7X35+Eyvzne4mjVQqZvUfAf5WpItNnb20yk
         DkU5SwHY4qF1Z2yKOjODkbarOX4svLLYJoIYiB4ULMIfjIGoNclRsyM9owLH1dahheA9
         uWVsyoTdnqYUsWMfqpZWonkAVi3WkerWYEEEc3NsWXU07KBj4ysKObJKtqBkarS1oJcl
         zX49QzT/RpMx5fq+fXu+dWg6qfP3NfXPIl7P89uWx/sELX7i4W/iXifF22iLLohBTvrp
         C4vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816874; x=1797421674;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=axhMVLxC0PASKyzl+ZYx1BAlTqORexOKfg6B6p9lAI0=;
        b=2YcHD0TFTAOIQLdRoEX7WA6xO39e6MP1jMr/kgqtVw1698P6aiIXbTUFkX3MLuGns8
         NPMICdPYq7PMl0PU6fsmR/aki4Qnu8zANDG+QufW2jhKirt7lhOflm49/HtxgzsI2XIn
         UvE/4aaMnR4G8Rt5GSm4yTo0fsx9b6JwmrVziNUplOYH/e7aVuGSJtxhIRW7or7qp7TI
         1dC6yIdW+GnH6LLfgW4p4AiujBlOgIM8VRb8p0RTPPTOskGArmjSZsKq1v5aGyx1cOVz
         4oxJ64+5KMEiE/Gq/ujuq831MpVJrIaVGcKszhmsRzMg8KDQgin0FIIYAno/xCJ4uK25
         FV5Q==
X-Forwarded-Encrypted: i=1; AL+hErF6pgCbkDLAfLU7KNSAi0ayABEvP2vojOkXSBR8FNXhVOrp2RNOFuYO+CybjabMxRlntYifM0YCKSacBE4Y@vger.kernel.org
X-Gm-Message-State: APuU4Z8SNN47PQ+yJTZJ/6kc2+swlTDmWPeUEt0MSIAXkOm+bKAuvGCP
	hj0qj2hdCSSBrqAeeqYxBtzoGQsnzvClngzUz0lbHxJCBn5+sONxEemCgvwbc574XezakAKAzPL
	cU/c8R5HWthxZdlPguc9Pkj+mujAi4c7z3QeHCPISOP40uhoSuTzCTvt2esT5IW3zDWxD
X-Gm-Gg: AZFdTZdFAMLg0CR4mnbh06uaOqo4+Id3uYk+/yVPIGM4+c8af0xCHi1+RYNM/f4DC2B
	jvyZ+eFxFbii9gJBy2mvAf+G7skHWbv+Ht/PYUfj5O1iGO9mg0JTB3XwM1uyVE8BlUIbORKB6Gc
	SXVFgKSfCTBOLj7C1q/gjjlGuS8mdANZF0j+d6FIdpdNlOt4xN/Pvo7226ZtOitwapS1oKyFRbz
	zxPkYWfMxMqlrKnGwa9hyWEIwecYgHgCv7BWFiHNoDzVbk4nweqV45QONasOU/79K7HrxTUYdU+
	2UrwhrKsV8DlM4eDZ1kSgWYT5ZGEulGP3kkrOAP/jkgjBDDA7SM537mRp9CGJWcdI663UBsp79h
	vMqoxLeD8QS5BArOh/cnkm0W3EyK70vusQ908GSc3p1+dmx0EsQ+/jWR5evxjzw==
X-Received: by 2002:ac8:6542:0:b0:54f:863d:92c5 with SMTP id d75a77b69052e-55e7da92c91mr28890901cf.68.1796816873554;
        Wed, 09 Dec 2026 03:47:53 -0800 (PST)
X-Received: by 2002:ac8:6542:0:b0:54f:863d:92c5 with SMTP id d75a77b69052e-55e7da92c91mr28890571cf.68.1796816872759;
        Wed, 09 Dec 2026 03:47:52 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d3ee9dsm33196415e9.2.2026.12.09.03.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:47:52 -0800 (PST)
Date: Wed, 9 Dec 2026 13:47:50 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: zhongyuan026@gmail.com
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Subject: Re: [PATCH] clk: qcom: gcc-sm8550: Do not turn off USB GDSCs during
 gdsc_disable()
Message-ID: <dlwomsuxkvgpno4z3j76fms2tshk5sakookgdhh2ml4ddslu53@jnyiw5mgsbmj>
References: <20261208-upstream-sm8550-usb-gdsc-v1-1-2c458c26e366@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-upstream-sm8550-usb-gdsc-v1-1-2c458c26e366@gmail.com>
X-Proofpoint-ORIG-GUID: wFcTBDlQo76EF81mx4p1-MBjCt9hz4G_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfXzhK5RcHQ6lcj
 szGvNFqdwMEjtwWSKbySA99anti7Pjn09aAhm6X23JSm5NAfObO5P2QYsf3ZiJoXFZ4Zq8+1VAZ
 F1CELZwDfIrR8pMfkk91MG/J9jG4xDg=
X-Proofpoint-GUID: wFcTBDlQo76EF81mx4p1-MBjCt9hz4G_
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b193fea cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gRXxPLpjTuWgyAaeHogA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfXxiISaUEnAyaW
 CLBWnHwhecI9XLypHSY+EojWo9JKmCOAQ2YaBv4Uu6T2IWhA6/lpDTlWvV3lt8Z6LTF4bbu81hm
 i03xVAwCDsTRdge61tndI8amxEZRfFlf6iwsMJynYkckWNR89Si8LrHQ97/SCb6BzZWMWVjxZlw
 7mnrXmM6ceTJerlQid+5GJELygb19pqIcSniotxjiZe6klWD/idFW3iLeY+Zv4LgPTuDxJYOf9j
 51+gN/KdxvmdXQFnjH9YuvCSwJZiKw100Aa/aWdw3VUbviISA2jF+nua9BCQh9LgS88/UpSVIak
 2YlLpIyJUrsKKUEl6E4MUL94Cti78YJe6hInez2DtpepbJgEO8CGuKhe3pBY1DzTYe5mRtD7o87
 9Grw+x3akKunTKls5sI6qx60cd9/Bf9SyNw07+DY5d675x0DM3DqTwDOJuv3mL+uNeuCVheYSHU
 gcW32VaQqEJYV5R7eig==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090043

On 26-12-08 18:41:53, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> With PWRSTS_OFF_ON, the USB controller and USB3 PHY power domains are
> switched off during system suspend when USB wakeup is not enabled. The
> controller comes back with its flops retained (RETAIN_FF_ENABLE) but its
> memories cleared: on resume in host mode it issues a DMA write to an
> unmapped address (arm-smmu context fault on the USB controller's stream
> ID), xHCI reports a Host System Error, and every device behind the root
> port is lost until the cable is plugged in again.
> 
> Keep both domains in retention, as commit 8b75c2973997 ("clk: qcom:
> gcc-sm8650: Do not turn off USB GDSCs during gdsc_disable()") did for
> SM8650 and as SC8280XP and X1E80100 already do.
> 
> Tested on the Xiaomi 13 Ultra (SM8550; v7.4-rc5 with out-of-tree board
> support, gcc-sm8550.c is unchanged in linux-next) with a USB hub behind
> a USB-C DisplayPort monitor: without this change the hub and its devices
> are gone after a 15 s s2idle suspend; with it they stay enumerated.
> 
> Fixes: 955f2ea3b9e9 ("clk: qcom: Add GCC driver for SM8550")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
