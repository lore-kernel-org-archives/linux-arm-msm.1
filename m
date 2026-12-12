Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117516;
	b=TY0+sCAITIoEYNs/nCpW2DWEZy+BkS8OVBda1iKx+Q2s2KkbLibqa3KzxGaSQI8kEgSV
	 bnlqg+82GFp/brHxBuwtJjKhxFdjMKH/UicIvF2hJBSemueS91DcDKzdfYbTpTSdUZUPY
	 vJSsg2YArjfOeKc2vwNL2QfdS6z/hemE47ppJo3QLpeuXyNkAntIBTTtbiJ5C7QrI/g1l
	 TjXc8uZKc+L1r2nwObpcgp96ItdLtic0F0pxWpmWSUkjQBGBv7CICh69Cf3Oc+LUNTH/j
	 VtWSF37DuiLGhvYFGCzPnO9EJ7H4uxpdi84eOxm3N81iQGHQ6SRq2gdFvNvkPh7619Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117516;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xwDQW6DQbvtdVgLjTJ2D3PLRq0RBezBRcEQAMB/DdA0=;
	b=bW+DZnv/SxC+C+2FnritLg2p0AHunorZZ7VJRG6cMk6/rpPEwiUnF9qUplefGExqA3WX
	 tpkOJl74SfQHClhvdhEiN9b00mpdORiIoEo1QR8a0ASyyfdHLMVeUAz8IPzSSNkyeD9Yw
	 KZScoA6AQHe5cnjQMzbrLpbkR0gmUX2SrFx7aifbr9boUiwauo6duE59k5wg43+jDpWCm
	 pbVxUvvZKrH6qsX3yBJ/HMwghbUVDfVZShnr5idRoxIU3xhWWtPKGqK5dr1rBRNqkg+l5
	 J62kqYaNO+5r70YhJPxVeOFb/0ifMemrO73NnPk1Qum/2wy2O3K0JLsRfbbvdmCVdpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RG7pKIh8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iL30sGEg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440F0606A325
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 440F0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RG7pKIh8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iL30sGEg
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaPh6069160
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xwDQW6DQbvtdVgLjTJ2D3PLRq0RBezBRcEQAMB/DdA0=; b=RG7pKIh87YwZuvnu
	Yx8thWxP3HBjD4NAWFUwitlUNIeGrqddMQ0LbNqIXRQAAF5KS+4Y9HiLmT4U1hNh
	j/2vEWFCk7hBHBFehh2pvEVUMTxVOKUXo+qZFWejfB3m2j7o5lmwDvJ+u8n/lvEp
	UzVEP+CpXAikxlAJ3L6c1C2uR4P+5cuad96cuyhfvnFzWEHfZUqB0vgqPYkc1eAY
	c0nl2uaixX98squfKptuKqiRGxjExSupwkfJuVNjBExq0DZck0lBl6O0K7xGFdmU
	sM9GYtVb9o6oKTsq3VBTXQNQfUsCV/WprubI9GkRIZmpHip9PTXVb7RtbGsj/8Vz
	lLdr1g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhksm66-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:35 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d3e7ba879so39753501cf.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:18:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117515; x=1797722315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xwDQW6DQbvtdVgLjTJ2D3PLRq0RBezBRcEQAMB/DdA0=;
        b=iL30sGEgeKkOP7sZNRbxLw7PxCBvCKPtscyd7nI9dBSkk8brtRTAZhcT9OfBbzR8Oi
         TIJkPx+7ezBz4x0rhXoG0CsUD3kln2C17+FZXRtcxsxIlkhIk8aV8/3X43OeHTAAeZ8Y
         7CQF9g1nlDYE68T7T5ecHTyhiZD0XTiwSR6KQhK5LJAdpwbLSsyhsfsi4n+S4iatlKEF
         BAB/3ToVBAWJhDs0l72jOkVHEzbxbZtRl958Bd2txgzCUNlEv220+aXpjT664I+BpGFy
         1WiTD1Pcgoe+HMZjxsodmE24sNa/MtumYxCWbtloEhZ7TwkHRc76bkZHWdxcCWq2puo3
         JUPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117515; x=1797722315;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xwDQW6DQbvtdVgLjTJ2D3PLRq0RBezBRcEQAMB/DdA0=;
        b=MA5dzYZyDppOKe7UlgPJRs4g+o2n1tHOr0GwLAEADrsvqZTtq5RxYdipsbi0/1Cw1f
         SOBQTuwMDMpERRCpV3KR++TDSLWdvV+1Xv4yRbBRir4ukAiMhHnZ5K05YsDVm2VmNrXQ
         ENCYXkluFe49FwJrvV69+Lrenead2eljPtNAheOoaCnaRCSoGtxTzT61CHQV9KaURKdi
         FeWYUoklOsB2h0y8ln0OssVe5+zSRuO6H6pGaXSk2rizMaFVy6tqMsymmUPrpL49VUaG
         x5Lx/YrL836gdrBpD3POYGH4jKm5XUHZFIypL+Icg8nglkjzW/DJV1/RPa21KL5N2b3O
         whNw==
X-Gm-Message-State: APuU4Z8ErHr+p2Fc+WuH/1RmzUTfACGh9h1oJaB0Ft8EdG635QCI8cBJ
	YZd5Qs9sgz62gJ2qsqV1oInbayua5B0DGfKineeoG56xwKNPDZujOoiqA/OkRxp4N7rODMJicRm
	ucp15SePgdLKNxW8DB4HLBY15kBuK3jWFuUOOas5jnRdfLQBdbV+GeYwfoXkltYqfDspp
X-Gm-Gg: AZFdTZdK0r8xOFAyoTqOWbULNYjv8b2LdIUnW0IrfgJdnEu6XN/05Do9dMWU4PR75co
	+0wOLlZ8YumzrrUXDJPeX9C3f4qsE7S5WWVnnY0rQR+14w3EwNfjn9cSCHXWRnbkmB8Qx/ANnuf
	yoBqzmNtv+38ixFh4xIcSg9fSol2s9ovx16Mkp6jaD/OVVpflK+Nvjs4o6Br3EfrjS0j1Xtzrdr
	GiAGmyWM+xVO3+Bh4n04Z/cuZ0sZjAFqquhiPUNOOKi9H3K7jLvjuBjBwCl6ZK9wgEeAuwkqGdz
	PIZKwSiaixL1m/IY7Ju8IKYcOx3mrbTW/lz3v3ZHb24TOO8ja2NcIJIAEmGnFH8hkiIgAvM+wQH
	eT8I8a70NgL4CJSST+3hq7YNdUKIaC48X0rt7WtLx68xML3bRbZBP1/LEXUzwVoPuT2yNX3bOFt
	7gW2M+0yXcFGqiVaC44wfSzRFthj79+Zc+tQld37rqnF/CJrYOgcw47XPi9HD77A==
X-Received: by 2002:a05:622a:44f:b0:536:8f5a:64a with SMTP id d75a77b69052e-55ea9dd1edfmr42955101cf.63.1797117514597;
        Sat, 12 Dec 2026 15:18:34 -0800 (PST)
X-Received: by 2002:a05:622a:44f:b0:536:8f5a:64a with SMTP id d75a77b69052e-55ea9dd1edfmr42954871cf.63.1797117514155;
        Sat, 12 Dec 2026 15:18:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:32 -0800 (PST)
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
        Abel Vesa <abelvesa@kernel.org>,
        Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Del Regno <angelogioacchino.delregno@somainline.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Danila Tikhonov <danila@mainlining.org>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/3] drm/msm/dpu: Add INT2 GDSC power domain support for Kaanapali
Date: Sun, 13 Dec 2026 01:17:47 +0200
Message-ID: <179711279301.3092400.18116743608168759784.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261113-msm_gdsc2-v6-0-17adbce47220@oss.qualcomm.com>
References: <20261113-msm_gdsc2-v6-0-17adbce47220@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX+6pV8qgMZLL6
 J3dhthAvwR9DjqF7IDP/O1Is9SnNd7vkItoHQunB/f7mvhF+j0XDTa+8An+BCSFs3W0K0DkD4fR
 1NEaLvWtxXyjNt/AhLNl1wJE4dm2a1Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXw6DNXqSc6GMb
 cHy1hrWLYUVPuv2VT1KVzaAP2uyf1UZ67gg57dJcz9FW2G1Eu2VCf1pzp9EVLyQpxxg2uEsob8K
 eJNANt7N/vBwpqrq/kIV2bYhsP8F3Top/dRY/RJN+ls1Ey1IpmCfp3yYBxw886WtAqOxMSZC2oS
 vQZ1oyYlKGQctpq9corcYqh7/MqCMQbsfiDH+iDOEFGgtPWwV/W4O4kwPIy3jbmQt7FMn6fnE5N
 XLEEDhkqjiMa167dNrYqcl23+ZShzqQF/gulprhZQRa0JEFXYGX0JxhH/a95ThwYbklq6AqvIVb
 1A18zqBB2PbmsZ+9kVR076YgWQenNg8L2cL6TQbe4WBUQjaFZty9Ef/2/IWMpXtT0uM+Cq06XUQ
 pPdavKmU8rXPotfU/LNs7iDus8ZnBCDLXrkvKgJRBb6A7DFIXxxxQ/8MBvYpnUBKwMh35PfVnyc
 7ZDqXT7ErkXrKJaJXvQ==
X-Proofpoint-GUID: P2oreCh_dtsoBud8rchmsYbQpAfAErba
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1dd64b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=e5mUnYsNAAAA:8
 a=flRCj2FG5nblvy4CfYYA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: P2oreCh_dtsoBud8rchmsYbQpAfAErba
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Fri, 13 Nov 2026 16:28:50 +0800, Yongxing Mou wrote:
> Kaanapali (SM8850) has an additional INT2 GDSC that powers a
> subset of DPU source pipes (VIG2/VIG3/DMA5). Without enabling
> it, those pipes remain inaccessible.
> 
> This series describes CORE and INT2 as the DPU power domains,
> updates the DT bindings accordingly, and explicitly attaches both
> domains in the DPU driver. DPU performance-state votes on CORE
> are propagated through the genpd hierarchy to MMCX.
> 
> [...]

Applied to msm-next, thanks!

[1/3] dt-bindings: display: msm: Add INT2 GDSC to Kaanapali DPU
      https://gitlab.freedesktop.org/lumag/msm/-/commit/1c51cd5b7e5e
[2/3] drm/msm/dpu: Attach CORE and INT2 power domains on Kaanapali
      https://gitlab.freedesktop.org/lumag/msm/-/commit/0b210f7b6820

Best regards,
-- 
With best wishes
Dmitry


