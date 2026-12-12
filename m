Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117502;
	b=iOdnzhTAfXIVeyNuXr10w+8sS9OybfgjSr4MztsmhyKbnTffCudQGPLHt0XGu/yAJWkB
	 6FG/3TQPeLBkiLMpwqn5i1S7ZmIR8rO7hj6uUPvUjD4zSqbygkbrsajJjIZ3KewRPqoqH
	 JTHKhKt43lMJLFq2lZVZpPVLtp6FTdrxTBVj9XV8mehTK5qwZT463HQL4Hz7lVW8eSt7O
	 P0K68dgogTYPaRIszYpf04ff6ZTDjWYa7hnP2J/93axB0x1Y3voOL0dj98Yow2O7dUmcb
	 33GD+3Ox8RE3soapLrgH+6zEvdJuFQVAzs1rou2unFp8uBV7CbeGe78V0Ug/eCxhAJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117502;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/2u4sDqby8zkFKcz8RcEyIoruUw7RwJua8qiJt241OY=;
	b=xYf8J46wEkUba2it9/VjtzZYi7WM+W7/kXlp5mY+Vt61Ez+F460FJHJOh6HGtSldyImR
	 rXK32zFqmAMrjKi4nH42hfNU9dGhgHTfD05lEEv0930qiaIkG5CBeoUah8bjwqJLVDQE6
	 Jkei2rLh6cVqEtdgP7V/TjT7m2/yDn2JGVbwrd773zSxa9PoQsM11BA/wb8eGs4O4OJxp
	 F6N07l+wB5UCkXNQwPDjukDmjazXYvave0ZuTTPNqji/H32AS3gZ5orTK85itlQVqUIj/
	 kor6ts+98qfDhbTaLkUiky12lV4T18a/mIglKt7BKNbzChbBToUjZoxLS8zbhfWkHsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ci0687GQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Bp/T++ug";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48C7606A682
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D48C7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ci0687GQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bp/T++ug
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIag8r1647535
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/2u4sDqby8zkFKcz8RcEyIoruUw7RwJua8qiJt241OY=; b=Ci0687GQmOzBEkAG
	ce9QdCDphjtEJ36X9YK9UHBlHRHTCIAEa6VpOQr6WZxtj9w+mLNeEhg+NKl9HBdW
	edkgci1HUiVQXMa6/obnMfDDW9WEh0eWsMJ99c0HP1a4L/vKi723wd3MHPVOCSzM
	2n1xtky+WELhCAOWvBUj15i5Kuh10NOrumVxv6ZH/TY3O0c/XIk4grVWR9odpMgH
	E0e9caGtYEmw6tjnIxurINi7vqUET/EKKAPx3+Ksi3s9ebZJkjU4SESi8SCMQkzw
	B9dAOmUcfvEL6QIsY8FxYgM0huTLGQiPWkN7bmx5k15kPMsvvXPKhbXn/dfr10WW
	zgJsNg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk61kng-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:20 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53639e47be2so40146671cf.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117500; x=1797722300; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/2u4sDqby8zkFKcz8RcEyIoruUw7RwJua8qiJt241OY=;
        b=Bp/T++ugGG4LCL0gVrKLRCd5u86aB/fRrXJXCxw6DcB2JxRIFYw8YCgEPbDJvikIhY
         Fgt+mC+Mqlk8Z0S6JC/uxSp+y5en8j3ZNO1RpIRneN+pra65t6Do7EBJWGAqmd24mhED
         +ZRskftcJLu+eHUViSR666JsmRbp5kk8c2y8iUuYbLM8a96TMaZhXRGZ+FOMItyqPVBk
         cvodMUEfZVw5c6mC+JIbKsyBX9H8au2ecvaG+finQRjoATNVqTKp/5XiFjT4t3EwnJgK
         0cEAaHMFu4G5v51khDhHcTijAq6QbmcDC31Tb8rnPWpfQbrO4BCm9N/MPQP+hFNiB6ps
         beHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117500; x=1797722300;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/2u4sDqby8zkFKcz8RcEyIoruUw7RwJua8qiJt241OY=;
        b=jpDcrQJWiH2cx+XKXFFbDwEL+eCK/9QCCpCFXrp3Si3lRsUicOpLh52MU17Q7a3BSb
         avKYAI/Xb2EsVi/kqBILSbJPL7PSltw8ic2t6jqnA1ftoCe4UeH8Ka+bJ3CUQzhVHuyV
         CM5i53YqEOlHHuJnOoMdvoDYkjV4lpJxEB65oZxuobC4ijH9piTl5s7zZAEA5cIsGV5d
         wXXlk6SgOVrLhq0AYT2zR3JC5V2pdp7zp6xCxBUdKvdBx6C4cyyCokZNof9JuBs+UrTC
         nGAPjNWIxapbQ7qiS+SM+U0S98lxnnIEQ/frhxO/o5zyrqBNYOiaPzUuNYy4GBOBg1T/
         SSOQ==
X-Gm-Message-State: APuU4Z8lr0hz3wuWOpdbAhSudtS0BVaFgbnG9UTEpyqcExqW2PW9R8RL
	41wFzYuH4+4X2E2wyeVOuuhv+oDvEdwj6mPHBqZGOsnFX93AHdj8vBbdUXqmlltvL4JtVMXG3jB
	hmhWHdymJpCR+haQnGDRHEAJeP4vLtPmhnZHElMEMJQHkPL+sBYk9/j7XEpfdUJyvnPUZ
X-Gm-Gg: AZFdTZcfvUoKjG8gwcML+43ZbbddHSLV6OKufrOZxPjiVfEL9DpWM4esgv5P2MevWs1
	N96JSWU2PEzlcGjMIsJ42LtTaqEoDjhuzDQYCpSYDAeaA5MqgSxJ0LuxMKGz1T2FHb0Th9JiZL3
	slheZ0baQM1M94kAucsH7NyakYbmM1RYmQt8Eu/vF1JpGqCSKoam10ECBEPkMaesTBF8DHMHH/3
	pTPeqZUhCIuWZ10JvDHKjEF6I5xkYDKAcqT8c4UOvKGjYGnZpLOpwYJIMQqjUeiMtPwi+Ljnt9c
	DPR0qR9baejxmqPFs0uxYafbcU4VVtiXEI0bLA5YXHYJf5DfpCnLaKNTlImj1KNjowlDoBo8YMj
	/8TPci7TYvqIcbH2dO+jlBdpgU4DlctfSKIDQJWtP1YMa/8mpCVE38I9AIWMBO39mRSY9Io8iH1
	EMkO2QI2XZn+Jx/h4NNmZ9hxZ0IOVxnhZZLLTlJqUwcIVU+lEqqUoItKo8ql1SyQ==
X-Received: by 2002:a05:622a:191e:b0:55d:81ee:539 with SMTP id d75a77b69052e-55eab4ce71cmr36151731cf.10.1797117499880;
        Sat, 12 Dec 2026 15:18:19 -0800 (PST)
X-Received: by 2002:a05:622a:191e:b0:55d:81ee:539 with SMTP id d75a77b69052e-55eab4ce71cmr36151461cf.10.1797117499512;
        Sat, 12 Dec 2026 15:18:19 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:18 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>, Ishu Brar <patches@brar.si>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/6] drm/msm/dpu: Add SM7250 display support
Date: Sun, 13 Dec 2026 01:17:41 +0200
Message-ID: <179711279298.3092400.8110778865130649021.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261113-dpu-sm7250-v3-0-30bdec59d204@brar.si>
References: <20261113-dpu-sm7250-v3-0-30bdec59d204@brar.si>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX3AYvGvoRM8tf
 hxccKs4oC9Rj9Lhd38/t8ls4rGeAzy89eNt9NMIq4PtaCDtppP+PagHf43qexXEsof+z5gLd6ow
 y+KwY8JjXVQ9KRnhvB/LJGRKhJMUu8Fy7MBL9/nBGBtU6TizD0oxmTP2eag9osEgttWINivaval
 hmxq93h7y0jqa1ZgKEM1b8LCaa31TN2ksAjbIDS3EtHzhvd+gtBnhhAzq2U6nQZzP58uyjQnG81
 OKdmXaLDDsofc/x9gouDPBcoq/9OaSc089Tyg7cxL+u4WLLb6FZn7qFSN0yG9WSwB0ewzSmykfz
 /TH3Hz15N1NhNEySbpmUNwjr5OhjUPPA+gUnT0LrrzOtfk1ztSk4oxnXytW6bykW804SgV8uH5r
 IOKqwvpSjBBmvG+6bX4iy1iYmqcbSqSseQJFMpIfiXRhsKEaN/eTVWrLSwYttLjZdPKM20FkMfS
 xR8fBDXhU++fBKC3Bag==
X-Proofpoint-GUID: 7wUWPcAo5u-57GrPsy5rGRxuGHhn_XGD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX9FV2eV8LB7Vu
 ZnFjF1iCbayNRSetZoXFHXKOTyDlBN/Dl6Z7JY3TRK3O4ZgY7O81TqMnhEEZ1fDWb4AIlgNY5oe
 Xv+dVlmyJ3CB0O8zc6VCio06eeW5bfk=
X-Proofpoint-ORIG-GUID: 7wUWPcAo5u-57GrPsy5rGRxuGHhn_XGD
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1dd63c cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=e5mUnYsNAAAA:8 a=hgfVktfFyIJXnftP15UA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092

On Fri, 13 Nov 2026 11:26:33 +0530, Ishu Brar wrote:
> Add display support for the SM7250 (Snapdragon 765/765G/768G), which
> has a DPU 6.1. The DPU node matches the SM8150/SM8250 schema, so only
> its compatible is added there; the MDSS gets its own binding, modeled
> on the SM8250 one.
> 
> The MDSS driver needs the SM7250 UBWC entry, already applied to the
> Qualcomm tree:
> https://lore.kernel.org/all/20261027-ubwc-sm7250-v1-1-e766b1e264cf@brar.si/
> 
> [...]

Applied to msm-next, thanks!

[1/6] dt-bindings: display/msm: dsi-controller-main: Add SM7250
      https://gitlab.freedesktop.org/lumag/msm/-/commit/f298dba432b5
[2/6] dt-bindings: display/msm: dpu: Document SM7250
      https://gitlab.freedesktop.org/lumag/msm/-/commit/4597d9ee5f01
[3/6] dt-bindings: display/msm: dp-controller: Add SM7250
      https://gitlab.freedesktop.org/lumag/msm/-/commit/29ddd60cc739
[4/6] dt-bindings: display/msm: Add SM7250 MDSS
      https://gitlab.freedesktop.org/lumag/msm/-/commit/9cfb8f8f5622
[5/6] drm/msm/dpu: Add SM7250 support
      https://gitlab.freedesktop.org/lumag/msm/-/commit/648a1df608d9
[6/6] drm/msm: mdss: Add SM7250 support
      https://gitlab.freedesktop.org/lumag/msm/-/commit/2f2a52f85f0b

Best regards,
-- 
With best wishes
Dmitry


