Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994015;
	b=tf/ApM4/zwoYsGd3kVoEU3RtCl2ZebzcxzfBneDuGojgkCx8geI5MgwynuJ3vRC0nF0p
	 zkJ+5AMYKxvp4eeGBiB1Sjgpoi9THtJH2LIOUz9fhKBw6EOHdXgywhIFTEI2pjiQCXSCb
	 wY6wCuaQygl/3SjEx132qzvb03bYBd6+JXgEcIJLkqdmbxmR/ZXLzVOZBJzbNdlmCjvIm
	 Q1WX5D2kt2Ord369vYZb/t54W2e3OHi/JcDRgEuF9GKQJMIiQje+pCZvWrHw/LXE+bAfB
	 LBPIaw9tWTg27Lp3F4qyDBo8dhNyj3ca6V3PDkUW5JWrdUze63/CZ8L9CbGIoiBmNzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994015;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yU1RuYheJ+2iWw4kvpHS/llsWvbpYQuUGQNLHSlqTDQ=;
	b=m1lGwOS/6O2l8Idv7JkSRLLQRZcdpO+t0yR7ozDByCusyiix/2f8bsoJUcGizt0FXgPq
	 /hhXmb8TfuMZamHu/oF6PRJ4Mz+oLYtLB3Rg/HgYb7Qr2qXSf5bhKGKTLBbLdqbm57WI0
	 Tv1nNutF++wiJrQXQMPJUzirmVK3MUvOnk7IhsbF6tuj940kNwJI3x+iEhKg8rr4bdK7G
	 BvdOZefUpnwePu8lFlVItWlgPF+HNwmJ65OMjWxAggRG9D+lSuLWSpy+D4aO3rGcZvzd0
	 1XWZvWlVaYZOAh1bLgCQkiM9tWiC6HbcJMLYU1pk93W1LQJ3fibDoGpjh0NothxnUsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TixmDXY8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jVaYAwIG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DEF606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69DEF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TixmDXY8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jVaYAwIG
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p59r1483852
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:00:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=yU1RuYheJ+2iWw4kvpHS/lls
	WvbpYQuUGQNLHSlqTDQ=; b=TixmDXY8a6u/Pm7xL/JMnYHWpztqTAyfl1mpkHXZ
	jCo3iBNYY5DNjY+k9qMPktw7sMxpGnx7sTQfRE7lnncr58fFkpbGP0ICQV1y9ZSN
	cwhRJa0DXmq1k+5e9j9a/fjG0KXzYUdngIKGYrIkIKrmRc+yF+37eIenXsXJw25O
	hXtRoZcsgHv6rMtyqQLaR0KZjSoFJ3yR6vyYlXR1N0HsTJRFSToB2Qw2bZGeB5ut
	E+11CCCvr3eehiuKPVM4PbPyAgx9vMOKOaKBNc/jaiLgz6Ex8pfGW00FeYv4+Zlj
	D5cVP2B/skZBOFf9pmHxHkrFWbgws963zKSrr5Ba6jqKPA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhbht-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:00:14 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c5caceee8so15002921cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994014; x=1797598814; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yU1RuYheJ+2iWw4kvpHS/llsWvbpYQuUGQNLHSlqTDQ=;
        b=jVaYAwIGcqXr2xUXm9cvle9jyKVRHXswdPrj0NGu0ysVHrin7cEFygbVPha5EGUUgH
         WnwD4oWnFLftGUIaGyq2IHKQMeAJbIhx+OGLQbpFcOgeE/UuiW8HS9JgbMBxyysQ7qfc
         75wYVmhJjINR1eHnbR7fXXY2gag/44a5Hic6BpkoIIu8TPoF6jiprg+nLO7BZvDCbV3j
         90Mh8JU2gYOsznOvkexAl7H/oOTl2FwYcBQVGUd/jLV+r6WdrrMMp/om46whmUl4963T
         ZSCiW7s5z80U7W9GEPNutzXVELlJFv23R7kZyYt80rDaQ4J+ZXanOtMl6lqFOCWTTNZA
         7YOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994014; x=1797598814;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yU1RuYheJ+2iWw4kvpHS/llsWvbpYQuUGQNLHSlqTDQ=;
        b=iXsqgOoBWDfGhbHHFYcABaOjhndvPQJnYeDYM4LUcMGaU+aHPmT8cfoa+IGBhslXYZ
         nt0016JrWkb6bUEEnzjX0eyTgy55WxHqfGHJIrYH1HHj+qMaTDgN6JoCJqaUBGdtx9ch
         JAMv+TqvFCfOFbqyqW/GcQJw55DIVE95CTV2ObsPog8NhcPw+Qe7HNanQIhnXdD0q3cO
         ozG9q327FJvvpk+9YsgqQPXlalg+H0oGNvweEVJqme+ob9ZAtMLfptyLcg4guYOFqYYd
         STIYornMCze9m4Dq5+lx8m5QWC74dvw10cFfYdqy3efah52l2hFTd0oyugF3RVcKMGzY
         VO8A==
X-Forwarded-Encrypted: i=1; AL+hErHl464PoSiiu+/gzuXTc4ujQZFg1RJXI64DolXDE7hdLnvPNOovP0eJLQHevQ1r8GGjCKK0pGuFTkfNjkzW@vger.kernel.org
X-Gm-Message-State: APuU4Z//s5Dcfn8l/FLU2mIyOxArebsdByB228gG2Nr6c6C9oQzIYs04
	EYkr4ZaiEyTG4pMkjDEkgbJN2/k8dA0tNTFqHoMD7s4BV64JErDAiTQpeR26F4lRaxdtW/+p8QD
	zDkMSH8ituEFXbvmb7JUq0BD1zotOf3yCUlA1WTcnQeUUpkwtgRCAaxSIrKf9y5smiuBT
X-Gm-Gg: AZFdTZduYt84LQ6A42s5xpIW2GtIQk1F/4kcEUK52QnGSvVRaCOIPk1kTqp1SGZi4v+
	iq8wHS916lLK/xGJLqAXoUhrYsuSZClu6si2Qim0uBW/1sxx/2GQfuQopDDLMwBWL53eZXL3Kh0
	uQmOgPR2sIxZsdmSRMbOhnQG5ghIE/LNgcAKQa3WCN18ikRFcpS4qCOIrJ8a4AepNHVxccGJ3pU
	1Va20K8eWWEmuxyeunY1GkWGBrsJBW7wY8ArBBeKDAKXsPrNF9M2kWqt4+1wK5CDNQNhkhQumzz
	9RbPt9f7Fd8+pAfKGPa6Joi4vCCgRZtg39nd0kJk5xUUlPN9ePs1MbGr8gvlsXJ9FZhn587hX33
	oZUUkrALDaU01fq4RE73WURjkdS8mKAomOluRKkokIC7y5KaRcWoSzXxJ2LQ=
X-Received: by 2002:ac8:59c4:0:b0:55c:2c73:ba86 with SMTP id d75a77b69052e-55e990b281cmr41363251cf.28.1796994012990;
        Fri, 11 Dec 2026 05:00:12 -0800 (PST)
X-Received: by 2002:ac8:59c4:0:b0:55c:2c73:ba86 with SMTP id d75a77b69052e-55e990b281cmr41362131cf.28.1796994012165;
        Fri, 11 Dec 2026 05:00:12 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm50479195e9.2.2026.12.11.05.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:11 -0800 (PST)
Date: Fri, 11 Dec 2026 15:00:09 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Subject: Re: [PATCH v2 5/9] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
Message-ID: <tqi2xv2udhnlmbxzi47ioruaj4rxb47ztdo5a27qnoghxr2yij@2j5vomokcz7z>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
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
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-GUID: pF05u0OgWp89b4GWEXnVlLnQUdKy-Z0m
X-Proofpoint-ORIG-GUID: pF05u0OgWp89b4GWEXnVlLnQUdKy-Z0m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX/YALnDiJnMi0
 xs4DxzbaZuTmyaJmRm4IKVqssZNHCPwz14tM3hgZK1VemgPXpEvHQKyeKxLCzB48l459IBdwI2Q
 GRGIPPXKUPyZCVgb4S+ng3Sv7gLOScNQdGlyfqZb/uj00Jd1heOV2+/NZoDgqwQzaF8XSRcvj8S
 F1XmVTgSIN0Gaw+SFjnSwOXwYzQal+FXbfRSRJp+q9QRYcfv5sc817LZ5/f4m9dTTbS67kS1N+1
 e0xRowHNWz+AyJhxIAnVjdZCfG5F2gz55TZbPHV0ZIYXNqt80PXSCRtF9rTWwdMtTnZ9ZiSj6/G
 SqQArBe0VNCAahf1rz5VhC/RefkZVAYhpkBUPXjXZA5nAENaW+pfcERRbo4gLNSo7rAKxwfQ24X
 jIap5y6JTrmRL98GilMzcSigzN+au65OvNHc0nDh/BnZGOLpItaadgFKFpZ2x7fJ1Sj1QfJ2iMS
 WqY4w3ePwNdNwC3Rp6w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXzZO4hKEPPfeh
 dBbVYxrFIqBznBgd1NsmBgA5efw/PCljZgSbyXtBJ8Z+PT+vSDLu5rrwq98tLNmH+EZM6PlKUJm
 kwilhwY7EqsRWwBFN/xbNbQQtkuFMD4=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bf3de cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=dEph2ci-mBKv4lsaEXkA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:56, Jagadeesh Kona wrote:
> From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> 
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
> allow the USB consumer drivers to keep the GDSC ON based on the
> requirement in USB host mode.
> 
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
