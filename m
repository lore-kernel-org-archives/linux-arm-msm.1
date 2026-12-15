Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336136;
	b=dXuSqi9PbEuLArhkfyT0FJmRHDitPCG0/ru6qZ1zhuXiLkUUMk+/FFwxQ8DBv4zQiDL2
	 AOyVWKf84gT530uSi9qScsJIhquzGCK0UzVfOjSqXlQrZ1va6cT58QvCwO4MS9hD11gaI
	 3lwiZ+psGtepXbyFQVUEOubcX/in5CHBSjcSgovOIrWC4f8Ct/CX8z3w9DJNmAzBT84Zd
	 0S5SWEGlUNdPbYKw8V2gJE/TXfmmEzvdvkCQYo8sbwHSvrnKUBd6tKhOC9qkY8PqR6sa1
	 Q5pSqQ3K43IhlVi5MjFCvv9d7hxAVzh4cV55EXemAMQgp9GwJSjzdK7iLHxi1YcXMtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tWKtKapIhWYqi5KwC1Q/atCvVjIDNoooCNbI06ra424=;
	b=zZq41BZ/ejcYxzgpgANzU+HOvgKv3SOxHxdHJnPJ9xiDjJPL7gFyYYzn8rBcrsMPARBL
	 AT2bcY69tsyvKcRGN+1oeUFpq6B+4HknKNVPzAqLVXaKECqLg2dklb0C9dPOPqt0Orwc0
	 fC1NV2i6jf8OiVC+VGc66bEXEQSHELHhjr45s0PeEtauvC+R0EJF1H1mOzimj12x6Cll6
	 o/+lmFxMUXMCAP9yN1PAqaVtmxhJFrCWRw3wkyy20ujwKwVub0IG69qTSkjrOFxZgE5ZB
	 DMsJpm69JGNaQJzBHcICq2sEm0HTBX/DbMWbcCwhJyq832Cbuo8XZmz2YkZfJnh1Z6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROCDmoZi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IgHIlqUu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D2A606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D2A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROCDmoZi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IgHIlqUu
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9CQlC726341
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:02:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tWKtKapIhWYqi5KwC1Q/atCv
	VjIDNoooCNbI06ra424=; b=ROCDmoZifnU637fGWO/NAGTe0nizZLALL0Sl8fNJ
	FJdlkRECTzZm63KYz9ZxovxAfDhvDJf/XtTpnIdDHSpbx2Hw3jArHH3YDvhp45Bz
	wqUEiiyhw8Bz8GCmA7CFMEM/ek3RhPUm1FxkchQjtMzaroVyTZ/qpTu0eJTuwAKa
	qLAesffsYeTNqTnXejXORUxSZbd/Lisn0Pm7Cf/HWIjwLEN3e7v6SkNGKgaTG/6B
	CQDZKWGdkEwKWC4D2Q9R9O7c9trQZthSRwsSotmIKKnp4Ti3VLwfLEjPIwu82l7A
	Yt5isUQEP8hucogtKLF3P+LwGjyyYPKtkfwXaxEccHL0bg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtn2x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:02:14 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so1207295eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336134; x=1797940934; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tWKtKapIhWYqi5KwC1Q/atCvVjIDNoooCNbI06ra424=;
        b=IgHIlqUuUVYHUPTD6evGsl0TNVh5VllamB0x7ReH7Q4i95V3HY1axmz8GF0wHYBUkk
         pzPO6k347MVA7N1viYXdWDVVLwNcbSJYbe2eeF05d8UEk23/Ii2j1kdjlVTB14y1udej
         m7xWQ/lx0g5Hcw/i807kXsOlBH8gLbShwsqLvkkiYZc+odk6ANjMrmUEKhzqFP2G548B
         mNvlEzUpf8jR8PyIT8hftrEjcaqshamIPjXpAESTMyjRXMiSjYobqK6w/LOfIj1pfvSU
         iqMvqO54ZaFWP2nY/MTD1LWIk0ASdsWs+ktSnC3on/44iK40oSrPiILMyApc35TOv/hM
         gxcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336134; x=1797940934;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tWKtKapIhWYqi5KwC1Q/atCvVjIDNoooCNbI06ra424=;
        b=EPCJyL2+r/G14XtK8bkdG65TordebZN/vgBPc9zr46WeD5IlTcyg+KmB8W2ad/b2Ps
         J1S1biYwLt9Wgqv3FDrKe36VYPA6vugoi9tgJHTz+0Ka3awaLGUT2DbadrPvS1ksyuBK
         vD3n08XucPFtw5UosKLUmngYs/QzcofptTRGNEBLZTcYYZC/QZYLSd+OT68uXuVFOHYL
         AthLT22LwnldpEtccz5qjBmKD38Vp8kcZK5X2RDebxqe+P5vstwtK/XIz0VtmAq58PYa
         EwFgHoEk55dfnSdy7qbaJkCbovewa4m6bhubv3pOJBoe8kKYbNEQINlv8Yp6Qg5mGmPo
         8mqw==
X-Forwarded-Encrypted: i=1; AL+hErGjswvLhw642vjHOpYNfLUedynQ0v2Vz6ekyUahtMtNByMi5TwCxdDKP7Ke7ZrrDiuf0839l0FC9Fq1ko4T@vger.kernel.org
X-Gm-Message-State: AB4q+uGvCV36lMx5WJ2vXZoxcz2BOST2zfv74/YGF+gJpIAANMfmojRt
	8vGIvmh+HOMsFlTuDfjF1GWRnI9H58A73v/8ORaQRAJuJZDFHvM3bgQGm5eAyz2B0dndMlhCGRL
	EfkrGmqN1Z8oyVkkR+gskFqHDtpTaVeVanlUSrm/NRpDanIhOhBSFBa9ZtqTnEltmRNh+
X-Gm-Gg: AZFdTZc2d1Vest7t3AYOdE5o+eAXlE8vo5Nv/F0vXMmcPv5+koH433KP4ShwMEm4LCA
	P5YefuYtYS6HzN1LKM3gamOeGE8Z77yiBC56ObRlNRZJcbFL8qyjmqYzbneK8XKPM5QIX5HGMCC
	lhs4c8BbTGJkAtd1QLce9ScO3+bmLCsOSFqMKnrM1OhdErkopNYPXqW6L/SVwLUW9bwjrLAXAEz
	ngY+q2QIWz/9oleAkM1rW8yr2216AMG6FjIZqp9976BdFL6BlJtklqVttZ0YoO7NFCABGD0n8Ct
	AqZVZQJC8MsZWJjbayIWZD7fTaXCWj1qpkSOM34OPa5lZ7n5Z1S9lZEjKYOX9AUDPxzUIjhSzdX
	Ag9bwU2bbRmHUCXcGBJ85qHcyOuFKLGd7rS9eQL4z/GlbgB8e4aOHANo3+xNNy43D8KBUmxeDQ5
	he8s8YmQPc4eO5iceN9hVjWJhgaw==
X-Received: by 2002:a05:693c:83d9:10b0:38a:468a:3b4e with SMTP id 5a478bee46e88-38a468a52ffmr1043077eec.9.1797336133563;
        Tue, 15 Dec 2026 04:02:13 -0800 (PST)
X-Received: by 2002:a05:693c:83d9:10b0:38a:468a:3b4e with SMTP id 5a478bee46e88-38a468a52ffmr1043033eec.9.1797336132817;
        Tue, 15 Dec 2026 04:02:12 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm562289eec.24.2026.12.15.04.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:02:12 -0800 (PST)
Date: Tue, 15 Dec 2026 20:02:07 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: pd-mapper: add support for Seca
Message-ID: <ayEsPxTSEa_Z4s1Q@QCOM-aGQu4IUr3Y>
References: <20261214-seca-pd-mapper-v1-1-727e8e001ffd@oss.qualcomm.com>
 <a8336671-696f-40af-99e7-7dc188ddb09d@oss.qualcomm.com>
 <2y3le6y2jhmhfmkdymu3in3qmhghggf2fjzzph73kixkhxv3z6@efwuzl6mmmag>
 <be3e6a0a-e7d3-4040-8c1f-5d2d2c8e3476@oss.qualcomm.com>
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
In-Reply-To: <be3e6a0a-e7d3-4040-8c1f-5d2d2c8e3476@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX3Tkx1tjbG+PU
 jRgheSCnaqje8hlEgqAAzPw1B5sqSikMk5oINl9XWtWMqqU1ISTkpC5Ph1t0Fj8OBLCAeGmLlaS
 5DJwBYO15RxijFidM40yNF982p6Pbt0rF4HQnhu/qOlg1VIuKFlzuHpI/ThwrTvg3mvlItaOyOb
 s5+Z9ROSWYI5SuC/M7Z2igpjfUt7qpX6N1KWK2h/K3KPMG8PeYSdMjGSA3bkns1m3g0oeNjL0Tj
 /QitCJAta5EAqssIvW+vgxeJ6uX7eJHvajTmYr1UGAr8DwcGqAExXjk/gxUUGEg4NR035+Hl+4A
 x3WzrD/Q9gp/2h+gVzgKuKKK9D3D9ewu9tVZaGYi91DKwLdix6ZQQNBTDPuu4EBaRsQzKBnPDRJ
 BlqPK/wL9/3qVtdaBJHfyKJVNWEbOaRrK/rsCFCLA5ZUQjG9dULDF5XBYB1IkieUC/Ysn3CyiKa
 zB9Y0Bb55j2BgJvRWIA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b212c46 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=jDPedm7xNKix-F5NbXEA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: Qpy8Ao94Bcs4SOp5VC6QLruvGlF5YBM6
X-Proofpoint-GUID: Qpy8Ao94Bcs4SOp5VC6QLruvGlF5YBM6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX/MoBh4LvcdDL
 zdj/Sitfk+E4eLpGvz2chJ+e76S7cQj1uqsoB4jaklbeEEWmuwGmsKJ9URFuwIDox19F9ZJhZtC
 OEB95vnRwwQcjkPLcvp1D++paVOlzac=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150047

+ Rafi

On Tue, Dec 15, 2026 at 10:57:22AM +0100, Konrad Dybcio wrote:
> On 12/15/26 10:53 AM, Bartosz Golaszewski wrote:
> > On Mon, Dec 14, 2026 at 04:46:01PM +0100, Konrad Dybcio wrote:
> >> On 12/14/26 4:43 PM, Bartosz Golaszewski wrote:
> >>> List the domains published by the Seca DSP firmware. Unlike on Nord,
> >>> the second ADSP also exposes an audio_pd.
> >>>
> >>> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> >>> ---
> >>> Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
> >>> slightly less powerful cousin of the Nord SoC.
> >>
> >> "your cousin Nord can do so many TOPS.."
> >>
> >> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> >>
> >> Konrad
> >>
> >>> ---
> >>>  drivers/soc/qcom/qcom_pd_mapper.c | 17 +++++++++++++++++
> >>>  1 file changed, 17 insertions(+)
> >>>
> >>> diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
> >>> index 9e2e7c8cf943516c13cee50202488629c06dc536..5a40a8367e41c0ae4e86c73f22df3a4698e49f39 100644
> >>> --- a/drivers/soc/qcom/qcom_pd_mapper.c
> >>> +++ b/drivers/soc/qcom/qcom_pd_mapper.c
> >>> @@ -277,6 +277,12 @@ static const struct qcom_pdm_domain_data adsp_root_pd = {
> >>>  	.services = { NULL },
> >>>  };
> >>>  
> >>> +static const struct qcom_pdm_domain_data adsp1_audio_pd = {
> >>> +	.domain = "msm/adsp1/audio_pd",
> >>
> >> P.S. doesn't nord need this too, for all of its ADSPs?
> >>
> > 
> > All ADSPs are there. Am I missing something? CDSPs are missing though,
> > I'll send a fix.
> 
> Right, but only adsp0 has audio_pd

IIRC, Nord has audio_pd on ADSP0 only. Rafi?

Shawn
