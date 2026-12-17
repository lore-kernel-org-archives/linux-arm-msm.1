Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517038;
	b=d7LF9IcCHW5CehKVxP6ML8eiegm8HtNH+Pn1U5x7TcJGHRgDEPgQ31UIGhZkuANHgb+1
	 +jGxiMq6n5bBXevw3aNusoVOF6wVry/NSuPvHFnvWoGoYIQxBUqHsu6lj2NYxYYwRBtuI
	 L1Ryep+Jy2a4FNWE9B/Wzw/DidVP86qtpLLmE67QJfj1SEFaP3sEtfTsce6t8mHwQ1OPb
	 myNz0ZbTwEo7fjBrbpOak18ScLiHDuURMMF8WpjE6iJlFXXKmqDk+c4oYR3FQbRzfqljt
	 rdTDwjUGOJjqPmWgTB4+gUVmsKMHAUlZFT2avTFYmq2UelZ9ouw3qAI/xizrKn98Giw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517038;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PX2qfP3GYbqvY2xQuJZ1aB+nQzG/a5MyMSZJGs8+k+Q=;
	b=wwh75YCYuhMmzHSHbASzD2fHBKO0DRYDWzvT0qADIYmQjkNmB6BvCjH3qVtS4ZRUJq/E
	 fmAoGolLP4EqXLlwaaRmvaFzGkTYopguQCY+QggIcOxVzyatP3XJwbAGeb3neu50ZImJc
	 2b8K3vtKc/efLoGNHCVXPWByMgqzBSuLMPmMbJp50aJDY9L8tk6zSkZ55LE/BYe1lbdby
	 ysdSl+K9HZEswEhPILwtlqJF0zcSaefh0X1UsHr0eHsniFEttcuJtkroqs35maeBShvdC
	 DXSNPztmNzppaGannkE32RNgUHHjXDD3clcaJzFg4EW3QqdPe5Vxep71nA8dTevUCFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E98jb+NI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfJrfgHJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3A4606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C3A4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E98jb+NI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfJrfgHJ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQwmk3290003
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:17:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PX2qfP3GYbqvY2xQuJZ1aB+n
	QzG/a5MyMSZJGs8+k+Q=; b=E98jb+NIM1I37/IDWKKuF9nnlj/T8/yqb7vea8xz
	SonU5sq9pkv16AnCTxkTeGY7VmCmFT+th2HCMAsgcWbsaNFyhFcXBhNMNXTFhfbV
	wRGAD3j1dKw+iBb7LW8+b0FyjpxB96S2xJv8i4yRmhud1MF1XGL8Ic5PWkBbdMjL
	iuGDXfga39A7jAoIFWDLchWsyvc2SGwUvxw+z2ux1OyzcoiVPu2ZJeFfYJ9IJoMi
	eGnFT3tVA4kGMiE6349QP81HpK0wfvNvr7FtpnSFBGHFfA+PaH1Wn1nyP9Ua5ZC3
	jKuOGtWR0KXVW1ujdI9GiSBiopHARTQE+fq7jWKbKanySw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhk8v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:17:16 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f03bf163d9so232547e0c.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517036; x=1798121836; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PX2qfP3GYbqvY2xQuJZ1aB+nQzG/a5MyMSZJGs8+k+Q=;
        b=gfJrfgHJv+hAMDJQLmD6MpCa5IgDXtfJ8NXY60rthtSfUqjAiwT/iyuu7QwJRRq7pE
         GCQfZWUwAkRHBxJh/lheQ4iavxiRY3qGyf2TEC5ONjgnzCsjgQJQ2OTh6PUBn9/DnjRV
         nq5egYF4JWIfX+uvUquXL4niRv3AopR7XVyCFxQLBUdwMYDVz8nFohofrnFdwpm4dr48
         ncoWLXyZwjodPlkRpsxYq1GniT0OH7P1V4tciG4+H1U+BqUeBEbZOncjF80ohAyS63PY
         RzNECeybNUUYsVWlUZlWdsQ3dX7YKAM/nd8z7j4biLhPYClPyInFBuraSJjwjpxxfiID
         hgiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517036; x=1798121836;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PX2qfP3GYbqvY2xQuJZ1aB+nQzG/a5MyMSZJGs8+k+Q=;
        b=DvsDJlRy5gYuKqVK/F5HHwRDlPgQVyrXioEhiDeQfG5PYqPwsWiOtvuwwbXpUPMBg4
         qezBriB5Tsa+8a+20JWsF6DbTKXeBPccVhgjgHtlxyMdA9AbhAtdqMdwVsNeAoZqHLrL
         A/8a1IBFIORtUgLyFtS3scVWY0ucve9jOLGuKkCIe4BsaYSHf2eRlVjWxbG72Be99Ye7
         aVFrkhIyDF2Ix8E8PQ9fXtTtNZN6WcVZhd1bSNdA+mWRdOrEUZLluV9DIEg7LTzz6cau
         4qGizqXy3oX44pMmJxllEnLQTrOxCiO5qYe+dZ0Y4nGIbsNYpqlOlBvwBRRXSnO9f+Vz
         o6RQ==
X-Forwarded-Encrypted: i=1; AL+hErFh/85FSOohctN6H3Vo3zN21QcDDFO0KXrXW45shr5/UYgyte/nhLO0caS5XhF+kOvNh7igsdfPSvnmZRPh@vger.kernel.org
X-Gm-Message-State: AB4q+uE/NFhifl1hChpbUwnayOChMGSyzdChDdQFR72evGc01txSdVz7
	/y9UnErAOA9vqn7ZRlOP4YUaMszrb1x0HxLB9xtlwhktuJj6kDce24eA/1cqNpQJBnUbwHqcJJq
	q48G+Z2egIgSwHy8aAJxW3vxutCXK8j+pdZbYIIHJoncViGI6llRSrhmpZByIf4YV22pz
X-Gm-Gg: AZFdTZfBnfNGD4eOV8RG7LU/VzHoo7sy/4FMf7aGfHSnZcx6hcslUV2euNxGapGkg/C
	awKYztJLgP8kK2e263gaqkiTRyRvgkHzipImVchEv7wAG9nL7mBzuihG1qw+MoKrtSHAXZHRvYm
	DYohIXWatyhVR+RT7husmxlGVWexg+3lc7FSrhc76Rk3aCmj4c0MKzsYb/RoVHMwX1ftbKkFeKN
	U2rcK6TSunqyMWBjTPSPBCc6dRoRNV8l+r6zzZ5gE+xK0EMv/ROh5kL9Cy8sQ64XYcDoYamzPlL
	igcD61Y+FSv0L6V5uR8k/N4kqr2wZceuJGt5G9Ct96JvG87IaprAXsBjLAF5xtCxm40794tgRTF
	ez6l+xsv9EVHNSJ0ld1ShGS8zt6oMPsvWS0T3iXkf8xCEe3DYbPZCfCkug6LvwJUtEccb9BMTMP
	pS
X-Received: by 2002:a05:6122:e233:b0:5ec:b4ec:e93f with SMTP id 71dfb90a1353d-5f1bfb80d3fmr602070e0c.10.1797517035471;
        Thu, 17 Dec 2026 06:17:15 -0800 (PST)
X-Received: by 2002:a05:6122:e233:b0:5ec:b4ec:e93f with SMTP id 71dfb90a1353d-5f1bfb80d3fmr601994e0c.10.1797517034783;
        Thu, 17 Dec 2026 06:17:14 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm15822360f8f.44.2026.12.17.06.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:17:14 -0800 (PST)
Date: Thu, 17 Dec 2026 16:17:12 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 08/14] phy: qcom-ipq806x-usb: don't ignore errors
 getting the XO clock
Message-ID: <bvnq5ngyxrqpdz5fsa52hh7fbkdhxkpkjidoiohjxqvxeop6a5@fdk6wcxloiv7>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-8-355309fd8af2@oss.qualcomm.com>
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
In-Reply-To: <20261215-msm8974-usb3-v2-8-355309fd8af2@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23eeec cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=uvIoIGs-bcT02u1HiTwA:9 a=CjuIK1q_8ugA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfXzczK4bOwtS+J
 2wFJFwQvkdXk/+uxzBQCxE2Bx1F8IJs6JGU4EDNowNz5caYII8jOPvDTsK4ZXc/lEJMjCQ/t8UP
 G0gqO/Jet+rZXsk13BuQZ93EWUOwPOg=
X-Proofpoint-ORIG-GUID: Ry8-MmSRPsM9q4C4dsQpY0qzwKwuc5-J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfXyBKsGVIOZgnh
 eIRHpeyIvUzDdEvVkMlFDd+YLt1Xn5QrhXjbjB3jf2ktWkQn1E/GW0s4MY5x9eJJl4YvoSXRY2j
 JFr5Xlg0/LtnGR4idK6d92VtDwgLlZFyWyQxzdP0qSzFM1YxiBMf0ast8i/pqn9MuBxbTWvOkLJ
 E07ZS1Vyy6Vth88hgHsOQo79MEOEMCuuqK6AQVyh4CE3lLoP06CZJkpkFSrAOV/jOX1mM2ELVRD
 PzKELXUtfgATmqPUNhdFcVbjQ9O+DD/1YwxL6BNSR7qh4QusJWKJ4DBcJsEjRHPLQy0IDk944uE
 9cemJQfb+aRg7zDEiFQecYx1Y3U+pnz0LFN025ZNbGBYTPwN5YgOlXhsJ0T6X1us8PFnEHeDEnS
 1Yu6uNzWFD0YL/mUDTmNyBtn6sJOWOtoro2E1XoZ7fG/myRze1QZde9NH89V55JFd9ygX0bE3NN
 qplSyRQCdmo89GI9HtA==
X-Proofpoint-GUID: Ry8-MmSRPsM9q4C4dsQpY0qzwKwuc5-J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170056

On 26-12-15 19:14:46, Dmitry Baryshkov wrote:
> The XO clock is optional, but any error getting it is treated as its
> absence, including -EPROBE_DEFER. If the clock provider probes after
> the PHY, the PHY silently falls back to the configuration without the
> external reference: the HS PHY switches to the core clock, the SS PHY
> stops using the reference from the pads and fails to initialize.
> 
> Use devm_clk_get_optional() and fail the probe on errors.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
