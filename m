Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517271;
	b=p3FcL0wRKTWJfk4rQZWqpNlJzPcTMIH16iaV7QPLkftKxQ2tE2h4Qc7O3Nx13Q+pQxgE
	 2ZjP7yd+YnQOr6U6i1hwE2q18MLv8xSAYuLHctpfsxu/LBxGskupjWF6SrkzoY/BTMOZw
	 E0jYz3l5WaIZ0+VOuznZqwKu9fNIMRF3QQZzPMquwOkViD4jpUJvJsYM9hX/alL/A8h0A
	 Zg4huBAa8rJhfCCWf+2LOOFxgqwx2guoyLmvG6iy22AD3K9w092FPiyMaIB36Y3+eUC4o
	 3loDzfadXg8bMI7CyH47pWpXcqFg+4HbKbJGf0blB231AWpwTKjN4yAjvqV+IlXxymA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517271;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AFanR1bKeD15qJpwq66VciPliF0L9wz/1HcGJKWcD2Y=;
	b=qlHeRxbdjecqPsxY+8XgSIpqxHxutqPgY/gVhx0te7yucq/JVqrSGHZ+hjs4hLE8Qf3f
	 CgwWm/5HzKbwbn1uUPJmXbdPIAuC79BnM9KFkPP4AsDNBPOsrDec5/C/Tfzi2M9Kilnq8
	 xUugVBOnF6vFtP/gYhzduujog1RDzzCLd6FdzDwsri0a1ujMQ/MComTX8E2rEDLyLATcO
	 pfFfJpIfC7uY8N3mDaf79MkFSuiKucTdwMAQ3Y8JmcVxuI/o6ebFh19JjKyCHSpYJWrEq
	 zHrxvjY8J073onozWRkrfW4bm/KHj/5pTNoSWgkzJlmWUaxiquxzrua0yB/aUQ7S4VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WPFJoUqD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ey8TEyXT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2890606A332
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2890606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WPFJoUqD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ey8TEyXT
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQTpB2375864
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:21:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=AFanR1bKeD15qJpwq66VciPl
	iF0L9wz/1HcGJKWcD2Y=; b=WPFJoUqD48pEARv8Hj+Pm9nVvJsPe4EvwOTgXkH3
	3lORxRlj1pUcB/haJJ2bxsx170hwAdd2GnmjrwfU4lofujOe6o1q1981Cw3WaBM8
	80kFqNkw+Xmm5nWluvPnKFfmFTs+JSZE+/eIBk6zgLp7fXx9b4nahhwGfdpfFn2g
	cGC6yVF7pwCo6SxOtlQyPbsXjgIzV+PEtxsXxz1K9iDsra7Yisob6BTVWNpPfphH
	PZFpQi3DTslEDyJg6RW2NF56X1R+5ObEwYnZQB9pVkWrM1Q3jKGvbO0sLBBVXk0I
	5tePTxW4ItKswN2Hk459705WKssP0t0EuQOJ6M0zw184Hw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51ck17s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:21:09 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a1868f1d81so84537241.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517269; x=1798122069; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AFanR1bKeD15qJpwq66VciPliF0L9wz/1HcGJKWcD2Y=;
        b=Ey8TEyXT1UyUOPkRIUe+L/esVGLXeC17XfIVBKUPKfYTMn89/Z/P+kLC7brslrFqMJ
         qXOP41tjdfnxCrj4ckUtkqinToVGicpJfxePDQVBMzQLuDF9sYxSTgxLOL6U0bkYxfo4
         fyuGqDpeQbFRe4wb9l057IVCBueL4kq6tGf7AxSyueT2HXlVxgzaqUcGWUUSyzICZKI/
         qLohtcDvcIPm+3/FNaIeeUyrWqYtOKZ7zi5wfUFVLvcFUd8Z0vTgL6KRxfbRpyk7MTGe
         5ru0YM5NXsaRN0pi/+MxCVY4tGLc51YuwFMf1qazAdTneXmFLF01LWVbo3vxVM8pBZSy
         4KRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517269; x=1798122069;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AFanR1bKeD15qJpwq66VciPliF0L9wz/1HcGJKWcD2Y=;
        b=FTi36kVxnhMmxs52LPvlBn1Kg+pnFVhDJOC9DMCSgorwYK1VxCQ5HtEwieMfGSK2YW
         yv4Z0APXcRdm4kDk+arYllaKPr3FbFHDHTm4b3dEA0QIGeBnzfZXYE6tqT+RIkwTt7+2
         3xXSBikxLB48a9eNRlg5IpWQvwA/wWNCIlvFR9HNO/UhDwQeRh9qE9XC1G86tidOjJDf
         PLBE/bSCuWTBsnsdw6uqOT57PBPjY7SbgWLpAqqPeGAL3DDWSQ9+hidgfCoNKOUXOnT3
         4oaSOfZOd0NFtI01MHCbFZAhE5/OB+dlrLN751O81KynL50OyK2PYKJIJBlcoKRXMSt3
         Mn2Q==
X-Forwarded-Encrypted: i=1; AL+hErEbxaFdJMi/xS3wzQdCcwdXNYyi7at1ZChV0CPC50Ot+B8Kqm6x3eRSTC77XR078gSTgIhz2ok39jfOa5kV@vger.kernel.org
X-Gm-Message-State: AB4q+uHtjCwcu+yNKApvxRFvFc0s0UFBS+nFtkWlDOcADnME4PYjNnOy
	poRty2usN7qxxLRyFuKMb5mjyXPAZn5ci12V4i47pVlVAON+btSWFoJYLQJ6ds8JxzbHasb2+Ay
	jl5f1oLG50N18PajWlyHMPbqpsDoabLtAyDhGJiXuO7rb6DRS6HpiIdcuVEY2OF/FNm0v
X-Gm-Gg: AZFdTZeJOXthPptpqO7Rb2jKlUIcJWmUEA2U5WCn5c6s5udh5Zqef3AfomLMOy4Hn4P
	NnmQex8M8jAGrlPCF3gnuxl6Blxd9GJOTAYjgHPLDOb/JCVuQU67FSAyo6yg93l/5bG58VI5yD5
	fuGf9Il++rUpiWP+y/IgQUey3Q+3XtnFIUzCJ27PmbAp5K2xlEZcV6ooOH371bxDVOGYA5lmbNT
	UmsKkgEEpA8NzyTQ3zQWEfIWLuTYaEmb/JFtUJ6j0e3ggv38TKjzj+Ylf8s+jF5CXffZzR5vjZ0
	YsiH7g3dv6OJGF0WfUh02tdVxHQxZEiv7N+e9KK51VCLjzj1/J2QYhkq6bIWRBe9LKLQeE9ON+R
	rqTuaV57CWyYZrmBPLYnOVNzz/3XWsnMbMoU00YPwBhb/HOVZKinjYrEvCES7T4Yedjra5PrRKW
	62
X-Received: by 2002:a05:6122:8f0d:b0:5f0:4c45:7a07 with SMTP id 71dfb90a1353d-5f1bfb60c7bmr610602e0c.10.1797517268722;
        Thu, 17 Dec 2026 06:21:08 -0800 (PST)
X-Received: by 2002:a05:6122:8f0d:b0:5f0:4c45:7a07 with SMTP id 71dfb90a1353d-5f1bfb60c7bmr610551e0c.10.1797517267898;
        Thu, 17 Dec 2026 06:21:07 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb7a0f44a1sm7670742f8f.16.2026.12.17.06.21.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:21:07 -0800 (PST)
Date: Thu, 17 Dec 2026 16:21:06 +0200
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
Subject: Re: [PATCH v2 07/14] phy: qcom-ipq806x-usb: disable the clocks if SS
 PHY init fails
Message-ID: <rqdchqixobcmg6arumfsn3ju5ewda4os4vg7kczcxwzobzcw65@7gevlelbxd6y>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-7-355309fd8af2@oss.qualcomm.com>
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
In-Reply-To: <20261215-msm8974-usb3-v2-7-355309fd8af2@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NyBTYWx0ZWRfX8SwGSBIO25kv
 ttT6xfsuTH/isjKaDmxMGyo5oFk/bcK1BWmKgV8CBtQvVcWN7Vw/e4n1NAwoFbwgWHAKPNAe9Po
 l2Chnw6Opt8LVZaTUXobUsoaHH5Wavs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NyBTYWx0ZWRfX9iQMwqr9H3e5
 +4W7hKwtTir7FwOfbLEptyz84DubFWtCbbioNnqEpVfQtZVpx2zurt6TNxthe4VBbWguE810dpd
 38uAKvfEJGF5/gbHYNJY6q9Ejy1gT66S+rFme0if8YWHDH3lv2u45qxtJbec6TYL/Lzf12BszE6
 YYmdbcSlmSidZrx3WGLlupcxkBNSoQKJbls/4KjU/cHTNk3qtzA/s6SATtPuoSYFDOgrOy08XO+
 mbJ8B+1duVSZRQ6b0Z4so55jMasHiJdqrgjjol2Y3YqQkU62uLptSpuPPajHp8zn38Gk3NSQQEs
 YTj4wY3jbApwPH2mUttAWvOeuB94a/RdUzBVEbnYxxR+KeyMQdMru3M7K4VBP0YGGBlgz7IO0RL
 hifqiHaRpqEEuJbRaJU9sOv+owIQwHWSuRVH6RhcL/q210OsCNbXJgxHtfmpbkSIAcBjw0TN7me
 FdawBBuCWCWlXxIfivw==
X-Proofpoint-ORIG-GUID: i6PSZnFwXGWjIaNZMC3IVuMW3Jh1N-cj
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23efd5 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=uEQU7mr4WfdglbGvRCAA:9 a=CjuIK1q_8ugA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: i6PSZnFwXGWjIaNZMC3IVuMW3Jh1N-cj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170057

On 26-12-15 19:14:45, Dmitry Baryshkov wrote:
> When accessing the SS PHY control registers times out, the SS PHY init
> returns the error with the reference and XO clocks still enabled. The
> PHY core does not call phy_exit() after a failed phy_init(), so the
> clocks are never disabled again.
> 
> Disable both clocks on the error path.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
