Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219492;
	b=ULT1zY7jPgVJC/pcMDfCXiWdgnyZEIIyjRK5wpZp1WNyiy8VsdQI//4gf1QqTSJxl1IB
	 Spri0TxHket1kYFskCkcB51aoSnFLCb9E8P6gXTfjlKRLm+KQrVUZXBjw0aODvZDjMLQE
	 berOmgfCVt7Ak4aKRmbLAhzwQSyfuz0wNYBiDFR7Q8uvp+qup/rs9hBVHdyQYVZI49hxe
	 TqceuCzEFeXkjYVOlJ/QMjdz6Vi8fF4h9zwhFtFk7ZZ79cTDkfxqOye8/Cd/xChsqgHsE
	 hj1l6E38mWrXca6amPyxVIEAfI14QEOkb5LTmY8m5yhR1Yfxb0+TGeX+SGjXrlvczBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219492;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=410iORrUTh3pfiqU9Ejwh+3Ufknk4wDjx+lk6kEqKPA=;
	b=piaWA/1Q9WpTGtHuzLB6ZZI9Uwd5P+3vGCWSMpiVU077l37YJHhr9jhB+B8uWWd7cTMC
	 DZCFwzsXEG/s0Kmp2r2r0EMvh2p5qmqgZ7/iKFt+Lm2oLo8+zQz3v2Y+uyqddsaXlbNOJ
	 Gr8dnb2YQAYmgW9pNy6cUvX1gAE0w3TMmyaEx4xEzZ93lIqWZxRvhbl1TJkSKfJ5Ns+B9
	 e50Jmn3URH+a6I8F0Nnt2IcezCluTG+ufv/xUrA/cP5ssm+Hd7yHMbuHQ0vmZ50XL7Dpk
	 Kmyyj3/g5Ds3Rx1ZVqPzet3i3Apa3M/9OyXmwvkT4WZnebF/pr3ImrizfLBW16z6Xvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fKnJrlNR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Si/2yZdX";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFF5606A68C
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 13:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FFF5606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fKnJrlNR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Si/2yZdX
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5HGG4159827
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 13:51:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	410iORrUTh3pfiqU9Ejwh+3Ufknk4wDjx+lk6kEqKPA=; b=fKnJrlNRSb4W1I9H
	V6HjR9BQ2C+mIMxThpXY5A85CzpSdb0dT2HYHzf+ZZvHnwsZobVpOvw5eGwsm2o0
	V+dwsHp0w4HgeAV3Kgdg+MmiPqwo5uacxgzZlQkVlB/h+plHh9gDAlcqLAkkwpjg
	m3hKjkKAhq3s+veA02G4zsL807/d7aSLu7Y2LWhpx6m9Xu9MYGvfHPK0zUsrspvT
	Bj5ogc/vS3JnRPn++Pe9KnYuo+HrXk4eqR4jU4SY/qdqnASNtOQOQMpsaiQbC+t7
	gCK1+jvy3xXfYVswz3llfKpe5geBhaivzqMKA5p0k53pPnj3BaTVtwQsBpejKc5E
	E4dCXw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a0j90-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 13:51:31 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso13083501eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 05:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796219491; x=1796824291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=410iORrUTh3pfiqU9Ejwh+3Ufknk4wDjx+lk6kEqKPA=;
        b=Si/2yZdXcZYrR6Z1CxA95y3dX27uey6/a8frpoS6OBeff+5/0WMQvnfv8LiCkiDXAM
         Y/QdmY4EaVbc6+00/V03XID2017qIJDDPWrXN/ApVKmun3E9/KMX3Ew3aOhKpO++6GFy
         a6sYVPsqOEol8CHSCVqhzlYxnKB7a6Gkwsoqju5p/cBdr7N3BSpv/iz1mMdRY7+1JpXQ
         5crruhyXJKDIcK/ws/UC7Sye8RTY6f22iBJgn4WeJH7EP0A+lW8aP6i9TdoguDhNLu9s
         p5fZqGsLwqM9VJX7hljz0rQ1Yly86/77C/XcAcXnlQDv+HJHc2iyBleQ232BLhqrTrER
         SpLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219491; x=1796824291;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=410iORrUTh3pfiqU9Ejwh+3Ufknk4wDjx+lk6kEqKPA=;
        b=TWTueSgFMiqDuZdUMWkAUGHSo1GdyL8SpKinh+f5IXJ9XsohFm5VsVS3/19uxw01xH
         dfEW8Dh+KbSWHDbfi3krxh7jqR5C9v+czXL+KOqbhwDV4uDCBrvV2o9quqGExuZtQMYS
         yi4jBwVdDaD4honPdbpUI4PFI/geZvmBEejGJYe9/gsuGvwgmX7o/LD57xURSgf02L4N
         e6FJtXPdCdrZLUtbkt638qDLHl8qgEceIxJxEZUOwx1dGwwz779Q3r+U6Ksct+y+DEvS
         l/9Y8X4AGRPudfXNbfyxOgxKZnUa3wccJiFIaVfBkdgYrAgZtqNYyguWeu07aJiJVMra
         A/PA==
X-Gm-Message-State: APuU4Z/Ryrc7YpuSqN5vqlHF62XKJO9QQ5VIFsXtG/3qax4rhE5ffnRf
	O2UIzryXMZ2xg+KCci8lHtBTdwEsAcQiHiUCB+yzBvSlc0hc5t9uKa1QDRelUxgwU4Dt9iQJbag
	8pM/pSxIYNCmDWUSsowIfFxR2wRRccJ4Imtgf5edeC5JYYBwunpxHu2FeH5rCNifN7D+l+D9cfh
	+CHfY=
X-Gm-Gg: AZFdTZe3p0lJVgXhzRZM/M/RmoL5OR4zC7s+Rcim1Iiq3EMkhRxsDPwf9PSqVbeizOK
	pKZYk1Y9CkjB9xCmnQoWqALT7cHsJjXXWzTy80BD0DKq3sh2wqmPJhCd9qlDSTC9wtJQRu9eOHU
	SueY1vfY778bDJMksdPSxOxq4UIPOQuysiR8iixqAIak0h91o9h2A2L3wnMHhrGgRunam8mTdpR
	gPSzhz5+4Bt4fev6foE5Ac+30EnQnNQVIdeV2CwW3PW7F7J/y7sqtrOuVZs2CSW589hmEjKM5O8
	z2Dpe2BkPqHJDhLD8+GkeqwEgUOLjB2Qr/PWl59ZDPHFLb2CEjk98qjTRX9i56nnteiDLqEDPCx
	hlerAqBM0p5C1zrDTdY3ioXaONYdo2NFnVU7Rgw1DhB7V1MmpWF7K48TL+F6G9/m4y5e1jNVef/
	dnPS9sFhyZc4XR41+/aGZwmcGNeu65uwKTaR+SUB97qT5gH9lhLgIKKSSJewjncFZC
X-Received: by 2002:a05:7301:424a:b0:386:b132:6eaa with SMTP id 5a478bee46e88-386b1327096mr30256531eec.16.1796219490482;
        Wed, 02 Dec 2026 05:51:30 -0800 (PST)
X-Received: by 2002:a05:7301:424a:b0:386:b132:6eaa with SMTP id 5a478bee46e88-386b1327096mr30256498eec.16.1796219489830;
        Wed, 02 Dec 2026 05:51:29 -0800 (PST)
Received: from [10.79.116.36] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm79911019eec.0.2026.12.02.05.51.28
        for <linux-arm-msm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 05:51:29 -0800 (PST)
Message-ID: <f0743b59-f782-4913-83c3-1bf51b97de5e@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 19:21:26 +0530
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] Add the PM suspend/resume callbacks for qmp phys
To: linux-arm-msm@vger.kernel.org
References: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: tXdE54FAg5fHApkqdfM8-xyJhymvYOXy
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b102263 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1esLFeGgxLxhNp8B0IQA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NSBTYWx0ZWRfXx/vAYjmDDGGF
 Rsq4B/P3K6M+94Pjp3Dc4fZ7IeidZa2+3DOHG0r3fgORubWT/x3Nb2pSAVeeK8S2S1eV/kOHaTJ
 1mBTCPcKO4cPcWq22NEo+18Cd9+/21i6MuqE8k2YsrAeYXWmiF4bLeDdK7ioWs+/R+Ahg0A+YNW
 0nnuqBscp7O0nk9PK5gOgYNcnx3Y0paHd3TUxbrwupepOO+RvCAZmeAm6d7b+sidOdW4QoQ2FIn
 y/e3q0KiaNiNpLW+DqAK9kP2B02GfG3uXeVB1BSjhCdGOB92XMuZhITeODP6whD97YU/5t/U2s0
 NyaM9cgge6SWNtyqgDAfEor4LBeIPvLIIka88Kdxql2z63ytAfe2bV5kHOhaIR1UYBAbCARtoKW
 kDNSsednyzSP45AQrW23FPiIKCVkf3ooP43f9PRvdp3+wT7tm4fFIe9Bgd1DQIqPImBI4ZCTqaI
 o3/M5O9NxhmBBqwLrhA==
X-Proofpoint-GUID: tXdE54FAg5fHApkqdfM8-xyJhymvYOXy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NSBTYWx0ZWRfX/aAfB5UmVKxN
 4A7OHAs1nJit8qN+WNi9eLUKZA+TiupPxuKfK44fEylzWTTv3lJ1xCKmu9Cx6r6r+VVW4mNmwGc
 KIY3CDsZ7SPosePKyTcx7arbKvmE81Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020055

On 12/2/2026 3:38 PM, Prashanth K wrote:
> Currently the phy clocks are left ON during system suspend, this leading to
> power leakages. Prevent this by disabling the phy clocks during PM suspend.
> Achieve this by reusing the RT suspend/resume callbacks for PM operations.
> 
> Changes in v3:
>  - Use DEFINE_RUNTIME_DEV_PM_OPS macro for the dev_pm_ops.
>  - Line to v2: https://lore.kernel.org/all/20261113103111.156476-1-prashanth.k@oss.qualcomm.com/
> 
> Changes in v2:
>  - Added pm_runtime_force_suspend for pm callbacks.
>  - Added mutex to prevent race between typec/mux callbacks with suspend/resume.
>  - Link to v1: https://lore.kernel.org/all/20261022104321.306679-1-prashanth.k@oss.qualcomm.com/
> 
> 
> 
> Prashanth K (2):
>   phy: qcom: qmp-usb: Add PM suspend/resume callbacks
>   phy: qcom: qmp-combo: Add PM suspend/resume callbacks
> 
>  drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 13 ++++++++-----
>  drivers/phy/qualcomm/phy-qcom-qmp-usb.c   |  9 ++++-----
>  2 files changed, 12 insertions(+), 10 deletions(-)
> 

Seeing a crash during resume with this patch on Glymur CRD, can you
share how did you test this?
With this series applied as well I can see the same crash.
https://lore.kernel.org/all/20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com/

