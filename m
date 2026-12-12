Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117486;
	b=2oi3AWFy7JXdGOQmJ+9Yd9t1XVWISgUekOENHlhB/3GjYN9pDPZeqOS9zVTs/Fa9ZBCR
	 2Zo84e8y4ql/86ZmuJGnQ6NaHtntC4K8Kl2X4FPXZzxuQA/wpD09PNqm6ZSes2cFQY1Ro
	 nAFd79mGUB+sSMdxod0WoIQJfaZaPJLuKU7vdSrXAPZqBD/VSyaOGMZU0a28D2ge9wR02
	 dzBqMqYKT4laS0DVbtXIbG129ewmojGh5FWu2Xb8TMrXDHAbQ7XPqmj/0ysH2piZrqNWr
	 egmYW9LaH2ci4Tt5WvvAq4YhqcKjTl1+sxoqjJ/atGc+FFjoqm59nD0jA7k+EZcKfGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117486;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yjd6NLXb5sqJfpeIu9EzE15s33xWfYTGt2WS7nimSpY=;
	b=mckGFyc+K56jHKBIg2i1BIqEXgAR+wVpMWDsJDqbF/BL4f3hYu21ppcWFpS5wRy995s4
	 ZRYqGgAdGu3dyh7uSjELw9R1Wx3S6jbWdtNx8l/tey3Nes2rQd27CPMGRkohXUrNOQbR/
	 PeywPXSP9Eq4S/NWLa1Kxmifir+KzRPkfZK7ZbqjTDvQhdtvw/Lo6//Vtk8zr6jUKYiY9
	 M58OLycT/ypRlkBvytKhQqUTHBCNTBGOX8m33b0hX0IcvGls/xKW7D386E1RgdRdhddDt
	 1+DF3drKQ3hirL2Up1Hi/Kloh1xtZZUyvvhtu5s7/aKgZxeL9WXAQSAB4L4jRdy4zoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QDRnelN3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmX1+V7T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799AF606A325
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799AF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QDRnelN3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmX1+V7T
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIal22445835
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yjd6NLXb5sqJfpeIu9EzE15s33xWfYTGt2WS7nimSpY=; b=QDRnelN3fcHSolni
	LP5fSOALnystWhok9rosmo+5VxjFrr+2BL3vJfvo7aysSbTy4fvvrOhLXptMDYOJ
	DYK62lOiYa2nMSktKw6OrUXVgkHN/eVm4IUcOU2/vzGxaJeKkbKVcCbV09ltqfbY
	WbGlqc92jNDOIa9aruX6c5TKLNvRLNeSEv+nlazEwSQP+lCoZwW+1YcdXoUDCNPm
	yrLQtNd5QaalhSH+G3B0W5vilvmfUSpECju2Hgu1GomCtVnWUMQxKOXRbukzVjUv
	enBwD16d+RiT1u27vsqQgdC1Kzjwpb9qxqg044UpyVD3Tmmqwf8mr5YzCuvugpF6
	QNQvqQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt1m9w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:05 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d3e7ba879so39749751cf.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117484; x=1797722284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yjd6NLXb5sqJfpeIu9EzE15s33xWfYTGt2WS7nimSpY=;
        b=fmX1+V7TLtmGuXkVePA5FpmWorahrd2GFiAcTz2kiaR1/qiSDgkJg4/HEYkqqmOCTn
         JRP4EJ1rSou0Fy/pIWXq/qJN2H+EAf8A+J2OxTEpo/16AR6koirhHC4Ye2eZ9FFqnaCo
         YLr3yBtJJo6qY17zecjgom0TkYwEIHSfFx1wFlR2sLQVn+1vd2lwovsokAEjqsTas1pN
         ajQL9HGRiC9SoYP7bltmDK7yE7X9qYGtqXH+rFq5Ysnjrk3zON84HxUfYFQGx8Ka2/CP
         nD+PiJDvYKf0ym1CaS67RQP0/IQN5kX5VZpcxVTfO90AvnEzdU5TGh4r02YtvbsLhgXu
         zZzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117484; x=1797722284;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yjd6NLXb5sqJfpeIu9EzE15s33xWfYTGt2WS7nimSpY=;
        b=2egcRZSPCVk5EJZy+1a2x/MXz5ojS1H0/Sh7FM84zX3e4hzRe+JYMwoIGWCgQndcb3
         WeCfyLAa7plX9zy8GVzsZ6BtRuFn0rf+nEk42P+naKPr74l962niaYpuT/2KoO2IrEqc
         eJN/gKCvNH5hgtESwfEZZN8f+5QHIM80SYXe2Kdi7gO49ivBVSfHeOInBQy0SPoBTSSF
         jih11h8m6jhT8z5jt7fTxawLdL06FPrTKyejudsimxpylU30N380MFAkLPmS3vKdtp60
         dyfuUZjjcHE6PKlEcsBbdb6wtnrYIBpKRepAjAdK5HkgX/NTp7ZGifBFbAeL97DzOeaY
         +Rvw==
X-Gm-Message-State: APuU4Z8Bw2UrwueSdz1sC53MicaYmEod4VDM0Vox2vzkLgXwlns5UoM6
	Kdbx50wbDCjpK881c+JcThsPBMJDxh1v6l2oWmDbZMU3JtVoB174f8Q9IkVJ0rYxP/nOtPwvACS
	jngdX5ad2s0GZQ20wJP48GHvOtoLMIIEc7Oe2XjviVgh35Us+o0PoxEaGhN1s+cu75GNi
X-Gm-Gg: AZFdTZfHe6u9MbeFETNPzN9LhE9IiYp0A3REog7kFAs7xMXklSqScSBN4tBEC7a3Xk7
	BLPZRu2S0XJbCm6xoxSbUz/rvMin+10MIlashaSiwAybrAKc+Avn0VMo3/E5Trd+3Jb8o7zW827
	Cbp8lSI+wFKW06yLL9UUhO1haKZqGot9Lv3mt30/rMs9YFSFFsVuRyCof+Tw7MAOvg1V7D8HYw+
	hqmq28o1+6tuuc1/WyBzJnE1QyjOtBK+D6o43JxIdFvfS9g6LQKdjqvc77KzsEAKNrbC8v0NRRx
	ADlKShuuLlbKgkJituuNofDeAoljPlC6EzzV6K3Lh9tI980TsVQ/5JYItL8HJSdTZ4bHm5++T1y
	DwFMJyVlf6B1CIxQCzH1YQvVANZR9V+fgci0ZxaIF3I0ZJ48F7JtdgGSc8v+/kU3+7ART6i77A2
	rKwfLRn8BQO3ysTzka9SzXesZt2iHkPbcB7tWds01+ftSFqDRLQ09ytpddf6hZTw==
X-Received: by 2002:a05:622a:14cd:b0:55b:f867:6f4e with SMTP id d75a77b69052e-55ea9ca0fe3mr44109081cf.5.1797117484551;
        Sat, 12 Dec 2026 15:18:04 -0800 (PST)
X-Received: by 2002:a05:622a:14cd:b0:55b:f867:6f4e with SMTP id d75a77b69052e-55ea9ca0fe3mr44108681cf.5.1797117484118;
        Sat, 12 Dec 2026 15:18:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        =?UTF-8?q?Lo=C3=AFc=20Minier?= <loic.minier@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
Subject: Re: [PATCH] drm/msm/dp: read eDP sink caps from .atomic_pre_enable()
Date: Sun, 13 Dec 2026 01:17:35 +0200
Message-ID: <179711279302.3092400.13876547326340495151.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205-msm-dp-edp-hpd-pre-enable-v1-1-deb11e490e62@oss.qualcomm.com>
References: <20261205-msm-dp-edp-hpd-pre-enable-v1-1-deb11e490e62@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1dd62d cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=e5mUnYsNAAAA:8
 a=l75bb2tBGa0Q4pMuiaIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXwIC2XGtTvxXG
 HrW7T0EnW3NDNz86Jg4Nb36QcoqxI5eoaxlgN+Ha3ey7pWT1KmBD2DjKxkRzvMmJ6bHj63APppg
 uizLW4IKCmLtl9sa6g+/inNMeI++cmwniD90k4Q/i1mMwgv7ez4HPOOh8DnCiEFaWy2qxXfFlWb
 CyE18RJ2NJW8gl0PnnYIhuggumc+s93J1CLYWbWCZLwI/KcNTR4AI/QSfdAGOC8jfbBGl2x1g9K
 yqTyvMDj+NfEHAZf9sd0Jg0QV0hUuqXNOYAy2iPxHbHr0Qcgdi44PF8FLxKdNznPY5Xkzs6SM1s
 np9waTe+HYiiJAV7ueK2rSUeV0eTu2JAMrEvC15viRBdtnqDvLM1TZYsBikXAfukcneNJ+3mujO
 J/2N7bs7a3FmFn3pFs8t+CZQfVa0Md1Ya3zaoykvadjmPqtkvFQHcWXa9F8WlUv52O5lA+OO+fG
 lj1TJj4EL4Gz9aDfTyw==
X-Proofpoint-GUID: rw1Q6Hv09TOqZ2Yv-WRSZ7svZl_EJVV0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX5hyqDgGQOJjV
 LykT9L7rTBiqP5lfwjhEKiXssJUuIljQg8lGf5iFzradKxEEUxNnCSyPYna+SdSSXOF61zj8WBe
 QQ+AROuqgKREDy7E9Ml+GwgS8ssoECk=
X-Proofpoint-ORIG-GUID: rw1Q6Hv09TOqZ2Yv-WRSZ7svZl_EJVV0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Sat, 05 Dec 2026 00:11:03 +0100, Loïc Minier wrote:
> eDP has no HPD-driven plug event, so msm_dp_hpd_plug_handle() -- which
> reads the sink's DPCD and fills in panel->link_info -- is called from
> the bridge enable path instead. Since commit cd07d6358840 ("drm/msm/dp:
> drop deprecated .mode_set() and use .atomic_pre_enable") the mode is
> programmed from .atomic_pre_enable(), but the eDP plug handling was left
> in .atomic_enable(), which runs afterwards.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dp: read eDP sink caps from .atomic_pre_enable()
      https://gitlab.freedesktop.org/lumag/msm/-/commit/d67a92da1ccf

Best regards,
-- 
With best wishes
Dmitry


