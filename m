Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121209;
	b=Sc+TM8ouYRMRWGASy7Q6Q9QL0x3RD2ay1jvq9nhxDQzSvrv/el5q/klq2LLl8ecI73ku
	 ZrbfkJnKIEeVoGoHUYa+GJ32K2juva/kYjQ0zx6wq+OKA3Sy/LN8UBelB9FlWuM46Hq8w
	 M2E9mRvRyu0sre8cI/3gmfwb1X3hKPmwhghZxvkuaGx+/37vf4CnU3KUfV6OqIuzSsVqw
	 yawv6ZYmYsveTGwCvH8fofd5Kofzwg8wzmPgCsmE8j3vQufT+sAuUlrZCpGp7juFXw5zd
	 dN6FO0t4oVwBfwfWBqgTZq0Jd3wPEbWeWGoT0BFuYh9TtzJfJrMt12o3qYgxVrlKLHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gBIcyP72NX0TO9gfeyq4znkw2lxdVNf3PvCO7zQ8efM=;
	b=VxbHXdWcq7MDmnILWC/1AfwLSKFP37DjllGxVW5ltkigIVcPSR2qHs7wnHbMgACBTxzp
	 arXaov05LKmVuIIXJI4kkMc7n/Af41X3jaejUrE5jtIRpJh0exDYBBhESp4NKp/axLTTC
	 GLwjcv6Ec3IJlPGcfgeOJGnFkYPuP0zxOaVdfV52s/BJAbfylovL9v8z6NCLQzqJgHS36
	 1t62Jbh2/3a+5kLBBF5eCr1W7ZquneDKs46CrRfghEpBsdsEnNuCQoDYW9RMFexhtndhf
	 i0eiyxKhDWekPZwHpqm5U9Xbs5PmdMTBioRlee3rBJ8HMQuzQKJ9jPQ9DYlGx3lnDXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4Fx2a5j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MG+Rt+no;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB51606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB51606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4Fx2a5j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MG+Rt+no
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3ORT3776038
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:06:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=gBIcyP72NX0TO9gfeyq4znkw
	2lxdVNf3PvCO7zQ8efM=; b=I4Fx2a5jz7toch5/XWgXRh7Ds+u9V3kUJYXo0l0c
	G473LTgPez1i5mN4AxLcMU0QgL8XbcBpFtUMYFvWCOZeh5eJI3JbrKINDI/A5u3o
	sIwYyTpJrop5KdFqymEAsNPvnLF3Gz3ZQpJkxlIK1nEmXxiWL7gMcAs0f9DD98bs
	LnLQqI50WG4KyIGFqYZH7iDI/aA4riGt1nwIAkDAHtV7KzkFfSbl5Hc7eUoA6qV8
	6mF3sW2tg/l64imzJNNZs4iF3rRh2XNz9wRqF4pDobmDcMlbWg/HroBaYyn5ndly
	HpI3I+Pf4QEm6/hg9ZMRusfXEBiJat+XGY8FUzbRQR7+6g==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4bvg06-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:06:48 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a358a57575so195551241.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121207; x=1798726007; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gBIcyP72NX0TO9gfeyq4znkw2lxdVNf3PvCO7zQ8efM=;
        b=MG+Rt+nou8e+JjI9SKeCc/UBieD3HIyWZKozpIeZJexAlYxuufEfRnkTFDKAB1zRVc
         01XPHoYzTlaVF6AIml68blfDyHBO4XQlni+CDvDS1HrfI9PsPgza7f9rMoklw6DCWUf0
         yZr085wu15q5MVx5AQ30gP94pUPSNS9OkKsll4OXtoP1yeF716zEhrvreAMr9fdI3C0k
         WMxqmEZHWhL4HUr4lDaem9pP4gMmoYOLk4m5ho6o1rJVxEeDookNHhJEThKBAN4Leop5
         oLRF0GHQeuyjFKjL+fWPspwq7H9spPbT2WjQpcI/DMnq4A/iWUJkBo4nGblDBq4igN+R
         2q4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121207; x=1798726007;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBIcyP72NX0TO9gfeyq4znkw2lxdVNf3PvCO7zQ8efM=;
        b=hj/xEWKNYi0Mgrf5Xj3H28EV+tYK3yoYHtOlTUu1/8RosZEfqi+gMV34zvW69CwgEP
         7QcXotNKXL1BpzGDFQFdkU8FBTwY2bdR2eeylUMMwvJ70ceim6T16yc0AP+lyUa3UQlu
         ZZNaCeYggnzJS0KPW5IUZ/w4ys6CdjstoVYFZVMTEbjPJ9FvvvZOqKAgfRDcnj7UU8a5
         EW9j4LTZI9q/dhBajqi3Gt19QTPCXSEoM/MG3LLIj5+q8rZOasD5ODz+m6Av8jUapq9W
         KyrV29pzvJDqEor7dyDFdK26SwI40rv602uEsu3D4tVdQ7r35MdjCa86I03BmKC+POJY
         pC8g==
X-Forwarded-Encrypted: i=1; AL+hErF3j2C8WwK6Vee7PHziraIeHJMjsb0WT2cKI9gfaEJF7KWcaR3SDCFR5gD2PH8NmZOtDnTx47n9cw0Ytfi1@vger.kernel.org
X-Gm-Message-State: AB4q+uFmuowtOh7TCN6/Gfmd+1hGNTTJBp9MrgTa6mIqSqUWLmMZBJDQ
	BuGgy3LUFk185eVG5Qo5qVttGea+/6vO28mfrrzbYvlnmuoPz6IZQlr0FV1VPEdjAVwFWE3w34R
	j8oKhi4viQQH1JckGLB2bdIt2/NXKT1txxP1yXSUnWNZ+mBT+aSLjj3m7+hXqgrVViKyL
X-Gm-Gg: AZFdTZd9RcLnuGBc/VZh4SPoql5rt2B+UeNZzDb1cxBcdSvNKCHx1OG0Vjp9WtCim0Z
	wCkrbBqU2XHXR+XuVyERsWBFeWbuPHKB+FssIKoYouCklzJjoueInSDKFVzrRDhav2oLsyTO+5i
	v4nngE6nee13AE4vE+n1lbR7juKx3uGdHHTDG/caDlsLGanVF8ybDqvgQshL0xdhysabxOz9Q5Q
	pfZY6UkIKF0FFdPii1NEb/4RmnuulrOnr/LQRnfoH7YaUmYBwpsZ0VHWlnn+HQR1okLDfVAfzhW
	vzujSJNH+z2mb6Om+ron3+eLQpJIh5zZmqhtEGKLwb4Nk7Eap1Qs2Rp3GwVhHQP5A0jXhT7mDiZ
	5ovz7UvCUUme+BUd+J28cguBOUy+25TGTJuQTuXq7gnnDOhjiXSsRMgscw2uPF/7UmLU+qiFVl1
	UA
X-Received: by 2002:a05:6102:3711:b0:7db:320c:8f1a with SMTP id ada2fe7eead31-7ddc0063e4emr3045750137.34.1798121206788;
        Thu, 24 Dec 2026 06:06:46 -0800 (PST)
X-Received: by 2002:a05:6102:3711:b0:7db:320c:8f1a with SMTP id ada2fe7eead31-7ddc0063e4emr3045682137.34.1798121206115;
        Thu, 24 Dec 2026 06:06:46 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm357421235e9.12.2026.12.24.06.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:06:45 -0800 (PST)
Date: Thu, 24 Dec 2026 16:06:43 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 8/9] arm64: dts: qcom: eliza: Add HDMI display with
 HDMI PHY
Message-ID: <jkfpgse4vdjt6d7h7fd4r6spfube4o5jctxwcl5ogqovp4njnl@gp6xw7qj53mn>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-8-cc003c7f5175@oss.qualcomm.com>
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
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-8-cc003c7f5175@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: -r91JDDP4Vl70ZpbgNrM0OAFEHb9pdCV
X-Proofpoint-GUID: -r91JDDP4Vl70ZpbgNrM0OAFEHb9pdCV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX8ffmemZo5VqA
 MdIS22nWvzEdJyy8tWpTlwzEQeSeY+S2c8KJ7+247kEBxjEcroo2zfBTRcNKFNlD3m7ImHqzMZW
 C3bqEPjjnlnAXH1OpSwVDr+BT4jNKTk=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2d26f8 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=UqJ42D1saUgdTbx3S3sA:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfXwg7yLqiJEb6a
 7jxw1J0uo23lNZh25z88GqZqVYVoPTbD2rL/bsGiu67tSHHA9nAQd03wSInWiIfPmWxcHMjUZFO
 X9XVGJvQF7M72cAo9ptXRipA+GZ3+m5sudHCW6oQ07YliKh44A1GW6oChl3vOlAHwanVo6pFfnj
 /9FVeJe8KYO6V15fkrD0K8aupKs7tz8qi1U18lJL68QfnCLb1ObpRDkW0PIvCrSDolu3oebwX78
 XGROeVyxamUhHFB+7zQIBRoHyw31tGAyh7xfN5eDJnxq8PT+Hw+XnHJ4oLxQdrR9A11axncTsmZ
 WfROqjzzKd9z+lchq9NIlzp3LYI0PblSJSo+ld3wyDa5zi5rrCNgHOsLDy4qbMq3GOMsshVpm5e
 ItlWH0E73u3mWgvKpLZKeUgGLQ+XFYq7qbGI/b57NDzHJ5WNqX2DQP3PneBBWu3eBOR/ZdD913V
 QY43zo8lHFoVL75StGQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240056

On 26-12-21 15:03:33, Krzysztof Kozlowski wrote:
> Add device nodes for HDMI (similar to previous one in MSM8998) and HDMI
> PHY (new Synopsys-based block).
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/eliza.dtsi | 99 ++++++++++++++++++++++++++++++++++++-
>  1 file changed, 97 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
> index 4a125ef386c0..7e3687fb6a14 100644
> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi

[...]

> @@ -3486,7 +3581,7 @@ dispcc: clock-controller@af00000 {
>  				 <0>,
>  				 <0>, /* dp3 */
>  				 <0>,
> -				 <0>; /* HDMI phy */
> +				 <&mdss_hdmi_phy>; /* HDMI phy */

You can drop the comment here. It is rather useless.

The rest looks good to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
