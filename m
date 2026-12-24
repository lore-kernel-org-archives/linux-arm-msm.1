Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094691;
	b=w9U2dC+AgqO7udPv4DTdAPwtU+fr299DveNw4OUxrRbNXO27fDFMe9FHVw8LgUSdJftQ
	 OzLAKOHwH+rw11VDuOC4vtQ/9oT+/b4YsweaKEoNTUET+1VoFsAZE4bcuapCThYuKHwYF
	 wi6AwRM9VusRP6osso3s+AZBZ6187Kfj3t7sopAqqkQzNKl4bWFHy7iW6luODILMxoitb
	 jHXpDSUnH5R9rBrH6vMGddSVxKwJ6/NjmbPSSEJn472N8HQ1k1Vl4xvr6F8JEQazNpWfu
	 3WM/yU5k6HH0GwP5ExVGnWMfITnI8Jq682zF9lhgAmdokHf7BSAFd5JjYZeP33es/IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094691;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dyV/HKHnvGynU25mC8lNJbi39osKNf2lniQZTZ9skdY=;
	b=zUl+uXSr1LCXhIsQb47Xd/aRIg8xDhQosco63aoAPowB15G+HfjQMDD5/2qUDa5LXGCu
	 HuX8BeO7xtYST6tvEhp4Ug7Gp16ZS2xWvDfm9bR6p/UJvJr0pVxYQyNWq3jHTaJ0ReEl8
	 JbybB1m9S/JSQvxfX7XuCUJvw8znf35DEk2iCI14WTcT5JXi2y/h8SGLhAeCAFHLcL4Uc
	 GwqYcwYUOrFYB43+2pMvISOn2CcPvwXXbD+1E5QotRS9stHvuQ+igV1UFti32lw/zcK9a
	 nq4IcmOSKbGePUuPrLsxeVK48+xEJ3Uo5ELORp0Y/KS4Hg8tqjKoWxmrxs2lX7xOvng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+PubFdp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YCwoCjUj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56D6606A333
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E56D6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+PubFdp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YCwoCjUj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SU6V274541
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:44:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=dyV/HKHnvGynU25mC8lNJbi3
	9osKNf2lniQZTZ9skdY=; b=b+PubFdpPhEv0dwZ4LPPwmE0kRm0q9uwQCGl3Zoh
	tDkF8krhBAdgjDn7mCwJKgVVOXS+mEEQPAyQ8yGj0cl5c/I352eQGsx15BY3Afy6
	QiVsxSijNb/zHaFkg2o+XJ8MI2HrleO+cNx62XIFtmv/WSMu4+hXL2SU86w1fWIF
	A6pDffBc116mP9ZkkzjaVhvXdXHXPhgLan2nJKDuX07EQYc3WFwLCU0SV6JlK6qe
	ghe14lBEUB4o6Dmk6gWz1OKlkGhqg5aIO3V8X/0ygLAOWoW/IE8KbHnEW7efAtht
	gsNpWH054gJlocNLh9KciDFJ8bmNTDh3227Tr13tqWY+wA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxbhb5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:44:49 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8ad6daa61b0so101217b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 22:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798094689; x=1798699489; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dyV/HKHnvGynU25mC8lNJbi39osKNf2lniQZTZ9skdY=;
        b=YCwoCjUjVqNCT2vIubKzJ1Clsz2Duvb+VUzku8hCqA4w4lbkcg6Za+cTwF+4R+Gtc9
         Ipg0Owy6OmsJonTBgy9lUOWSvdWdZY3roNKDVe71LXfiF2RjYaOsfI6OHGmkyFT8DvmC
         j99j921/5poBZCSHaVvV7MkqJGET3xQcL6vQiQZHAXc7288AV453twvBRz12oCudA0E/
         nIzRMIOHUgf8uOC89ROGkrYIQ3mFL2a3qitQ5c/juV+VjunBpfhFh7UAwcIih1VAd7ox
         sQgOpyuVl+c76UWOqLa87npPdDm8eeY7miAG+QnDQgKTXMgnNMTccZ/yf7DyXwVINdXC
         smJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798094689; x=1798699489;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dyV/HKHnvGynU25mC8lNJbi39osKNf2lniQZTZ9skdY=;
        b=qKgKEfY9DTzaEUIBCOUhEO/n1iAxc1EY96oI0A53iJnQQHhmw6QT7X6rKrIEcVV5Xp
         7ARPIK2a3F9zs2FQDlrkPgGFN/FrOOIL0D0nhefcRlPmE5bSmk/XmEWhY0Lwr7iaZZUg
         NCLcVtM9nDlOkE5Fly1K9BE20YnKbEy+dl5bfQdMDhFSwbhgIYzE+oqXFv53gtim/6ZN
         RvpryrE5xlIasSPvsSixli3nF9Tzt3lApmU6fYXEX9gfOTbzSvIR8LkHckKD6WZplvxG
         ILkq62bwon440AGEge6MtBmg4Udv6XjMr+1gOv1YonO4Kx70D2CRVmWGxC0t25gC8kTo
         6ieQ==
X-Forwarded-Encrypted: i=1; AL+hErEU8rre6CufceM3a+zp5xgwVF5MXYWt5GtH8bELvbw5IVMvPIsUhRXGhaXmolJfIj77tzfslYy1SJvy/ofJ@vger.kernel.org
X-Gm-Message-State: AB4q+uECveTtXj6mYMW7EHP3H8sL7GIj0CTcX+IVC0Fthps5twSB6agT
	rK3I7wDBDuRTuYYA6i8ZFf0EIKiAeZJWvFrWndF+hsIOQp4/OZfjcsLTs7IG06EzLTINnGDpN3g
	pl5wspz85Om+f8IPz/twQ0d4tdFpqumDXV3Z850Jja60CpwqapS+uvQ7ZQev8rtW+mLBu
X-Gm-Gg: AZFdTZc0MK0Pv5ezeENKadxv19x2dQksuWNNNn2xuxCY5OTb9w7TtcXFHob1UWBeT1o
	0V9equWeNLuY+qdC5kL5F6c6hsM0kx+zzfJFvEC5XEMJmF2gKygAE0V3yT/pU9SFuktt1LPIC7s
	mfA/KtxaI2tFUk/cmsDoa05VI53Kfuwm969bWsJcV0SjasAKCFo70H/muP1h3BGFb9XA+bUTQZZ
	5iwQK+C4XHV6N6be9RC9UkB4lpP+BZBRa/MA/T4t+OwJlgI+UGu/7FqZWYjtaRIZ0VRNjOgOZM5
	zPxzjXd8JKRv4a0N3OHtg8JwgcDfeBDWYnd/7sxYX/R6+NgHdFIJeYdBPAmiWljVz47hZ46Z/0B
	TaNLboHXoItFnpMYvVmBO7O3XU4LvPBFe7v5MbL+Grk2FAuYSL/XdSUxwPvMtUy/nIhbCRblagO
	FedPGnr7vPO+NQ8BiqB2w0QWgtH5dUkQ4WUvKp+RTJxWuO4wU8Yzr8QwzzV83Q4yHBPEIIIqZii
	HH3aJTSY3inLNIXLeoOhBjaEJJ0amBZfwULJJeZ
X-Received: by 2002:a05:6a00:21ca:b0:8e0:8d65:9615 with SMTP id d2e1a72fcca58-8f274df21efmr10774676b3a.3.1798094688973;
        Wed, 23 Dec 2026 22:44:48 -0800 (PST)
X-Received: by 2002:a05:6a00:21ca:b0:8e0:8d65:9615 with SMTP id d2e1a72fcca58-8f274df21efmr10774634b3a.3.1798094688333;
        Wed, 23 Dec 2026 22:44:48 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b2d0sm11830480b3a.15.2026.12.23.22.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:44:47 -0800 (PST)
Date: Thu, 24 Dec 2026 12:14:40 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>,
        Akash Kumar <akakum@qti.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>,
        Vishnu Saini <vishsain@qti.qualcomm.com>,
        Nirmesh Kumar Singh <nirmesh.singh@oss.qualcomm.com>
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: talos: Add Talos Lyra EVK board
Message-ID: <ayy/WEA26KFelL76@hu-vishsain-blr.qualcomm.com>
References: <20261125-talos-lyra-evk-v2-v4-0-73d768714a5a@oss.qualcomm.com>
 <20261125-talos-lyra-evk-v2-v4-3-73d768714a5a@oss.qualcomm.com>
 <1a034dfd-a8bb-4b7c-b281-a313b325ce31@oss.qualcomm.com>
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
In-Reply-To: <1a034dfd-a8bb-4b7c-b281-a313b325ce31@oss.qualcomm.com>
X-Proofpoint-GUID: H9rtVxCt2WK1Nheqv4dUe63LuiMYXi6O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNiBTYWx0ZWRfX/ICNVi8KmtNs
 s2K63sQn0N4dYKUaeBPbXaA+qlMTcXZWsyTUR2/ErYpd5PjtBzKAuwgtB10YE3IoOymHhIzVSHI
 PbBp7dVB3sbWzqUw5Z18HmR+sk5Tb0M=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2cbf61 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=85VEYsVFj4Hi-_p-SGgA:9 a=CjuIK1q_8ugA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: H9rtVxCt2WK1Nheqv4dUe63LuiMYXi6O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNiBTYWx0ZWRfXxoB7TJnmoo0V
 n4rQkIbzOpkVuoPKwhq7L6haH931toUKstNJ/ZviWmNVwdRP523Hc8zSngCx/WvATztCm3rpyW6
 c/tkNMJpbw0elTn0iuy8W2nBwXY+CxCYFX3U1DyUXfa4+VN3eunDz5oplmC42CJn7BtjogyOwAC
 Pu9h1G8PIxd1wG8JrkD1pnCmceik8wxdZDd8IFROf1LYsvieQK8juv4AcgtxpCD2lgabWVgJg5F
 /1pnX5kDJ2GlpRIfYJT9OCoxgyPgKiWHjhjwE4iE5Dbexz21qS9xv1Kt6bquNhrAE4MS8P2GbxX
 QXTIxF+foHzV05ZkbIgU93786O7WeDzPMSBpERaePcdEWEFuVq/09Twu1M5y4QXCzcbhB7wlTMG
 xnuk+ZzuB9beijLcMLuRmiUTSojmPs57n9HHCzSzlpJI6RPanbERnk111pf54PbJge5PJ30g0Tn
 feAM4HCafriy2ltqO5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240026

On Wed, Dec 16, 2026 at 02:57:19PM +0100, Konrad Dybcio wrote:
> On 11/25/26 8:12 AM, Ruchira Revdekar wrote:
> > From: Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
> > 
> > Add the device tree for the Talos Lyra EVK platform which combines
> > the Talos Lyra EVK SoM and Lyra carrier board.
> 
> [...]
> 
> > +&mdss_dp0_out {
> > +	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000>;
> > +	remote-endpoint = <&dp0_connector_in>;
> > +};
> 
> No HBR3?
HBR3 is not supported, cross checked HPG. 
> [...]
> 
> > +&tlmm {
> > +	dp_hot_plug_det: dp-hot-plug-det-state {
> > +		pins = "gpio104";
> > +		function = "dp_hot";
> > +		bias-disable;
> > +	};
> 
> This belongs in the SoC dtsi (like for kodiak and 7180)
will be moved in next revision.
> Konrad
