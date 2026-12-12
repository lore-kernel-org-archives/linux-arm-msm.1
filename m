Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117521;
	b=e9YlA0vrwaTBQAEqUD6MkadZPsWYnVIuD/+/w6PazRDs8ZQB5vLxQRp3sMtkRy8CqLul
	 oZqUw0sPwHRPTzcS/4IbKuV/XxHJEzAZQ6tQQXDCR235hat6MOhtvNylEjS9LBaks5fvu
	 jurP7z1O7cfTJdC2Jm5MC03bq9Pz5xLsxI8aall9vLY6ukRo/ykTAuIc2pTg/S2JniYDR
	 Jyxdm/0cMd54dXGJMLBTO5GmMnqJvAem1ON2WNxedwFwM9hrNinOMIl7m50BJzhQpQc5u
	 KNbv07v4bCkQNI86ST2CcJrru0vupQbUGexZIGjmqlpJ48ULrbJJ0gjw48J3UPUVgMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117521;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ThG8xGm0O+k9hW2HGxDM1ynEhSOvPlDqPeXb9smYc64=;
	b=TupO4CEIlR+4TmX3UnEe2nMjxkfhFBwUWONPsqHwxnvTngorKP1NcBWoSIJDkEitTZup
	 KeHboAaidJkPUYkpvMNvWoAwRUL4PEO0iZLUmyPh+zuQwSYh4mSKttrQPkuKGs5IBqj4e
	 rIjYID/aEDchXpqYaue7J/IEmiZFw7+vq5ZZaGeuBAmyu7yyqjj0h/9lwSjmCCxwfuybh
	 BWEnC8Rz3RhIhmdjLNzV9hw8n0pb69w7fqiGiTpKbt9E+o2PwJQfwKG5kx/i2b2f/lW1p
	 CklnzB3AeaDh7KxvxqqOU8BJbd0LOPtAJpLqRnvtcsa1Dab6NsXxd+j+YXA3/+garRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C0ftncvT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JWsn028O;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14389606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14389606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C0ftncvT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JWsn028O
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIax8E2225417
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ThG8xGm0O+k9hW2HGxDM1ynEhSOvPlDqPeXb9smYc64=; b=C0ftncvTWNcrh9aV
	J+5VePh8ox5Vs6mFaku2B8+jexuuZ54pG0d/Y5vOTkQuLDNcQsZ1l/3+ZO27VpBN
	HtbbfKd/vMTtWqUX68zJu9tr2bsTfKILwZijR1juKIVTl0FQLpXv+uDm69KRPnZb
	nSt53K1poy72F5/2e7zND8IuviMwZo3SChnLE9F5sY+715nB0CGtounNaW8Bf1+F
	/RCC1AYSMH5Jr6vcuVxgNG87YIPpR1dxt+igHqcglWXMofxvAtoEQZskPi7VOXFG
	Cb/hmhrtnsq2bGImgjzhKQswW9gXjVyVqElCGOWuN75bKHgQUNvKBDkwVX5JIBkF
	ZvHigQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrhn27-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:40 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55f25154c37so955511cf.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117520; x=1797722320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ThG8xGm0O+k9hW2HGxDM1ynEhSOvPlDqPeXb9smYc64=;
        b=JWsn028OedKXCzR887JNxGhsV6jLVxaPhnIYbLb95knne1i5gOCUsRa5mn00Z5FH+R
         WHuS+21kpjqXPJl2qqlmK8n6KVgPcB7ISqi4H6C33vqvlYTtzeQ5wwliQ3WjWzQpSkmz
         iwX64FerLrA3ZsDvuDaJUUtrVckrxRkIhJWH4fK8um+2AT1YtYnaWCvlFbSl+CRfAZ6o
         1Md51Zp0n1Xmk5MxGZ86c3AZM/HReO0ujRVRmQJpkCKfakoWCdoBwcrjWX6+tWPm97Nv
         S3RuV7IU6p5EL7mqIyewvEG1QgZ+/S13LqMvk/jcYJEAPq7yi6I/Pe83+WR3l3DdnXiS
         XlRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117520; x=1797722320;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ThG8xGm0O+k9hW2HGxDM1ynEhSOvPlDqPeXb9smYc64=;
        b=0ZXFS2VTI2gmYBFwI6oERvjveb9VMknzowt+vGergtDQJAYHTm6/vGxY/6LD3T8hNW
         WPN1FOHF93U1DxGtgRUQ+JB7W2pPrn6/xlCMcG5HHhbgvinhbC80DmqqhuzNN+BfUbxT
         j7RzyWpewpbfrTNE3HJmj+pLMXz91cbWKmGw7uDeITslRz/qWETjpcd3ps1Ok+BV0eO7
         fV0lANvTBfn4cnb+WsX7K86SvvpIsTQU/He9Ye7NGFxLBboPwmIaz400syVOD3hUYTe8
         +CKuKT72qTCeIDXAtABBN/A9C7Pd/n8Id6gWwIFrc+bpM8o8fusoR/5LspXUmNvoLDvD
         BdGg==
X-Forwarded-Encrypted: i=1; AL+hErE1LzUG4o1xT6rtt1Z9plPKoZAXSCnS4W/0SE6l+qse/ceElXA+RYAX0BUxIU9lbfM8sWlpotvrsyDb3Xx0@vger.kernel.org
X-Gm-Message-State: APuU4Z/bZ/Qlds61XHu+PwMbwshOpXqlO8yH6fNB6swvA5WKyH5cub9U
	mdgHcZuFcHp0SrO0ndU3qRrJiYSqVf7NI514Na+AdgoeA6I2ktqHOpWEMCEpkOC6RYEhx3OG5fc
	tll7ewMoVS06gC0b9AM7akwJ4a6ZzUQQ8NYpP4bcn/XvFbzwUeZz+d5nZ3A+5qRncWw1Z
X-Gm-Gg: AZFdTZf5IHIL6mFbRukhy44PUO2THexKuj7Bg/OAcDcB6FjjY0cbFByEBIvorkW8mBw
	O6ZWw8l3iDrjSd0nKpwWZ+U8/6Eoo4lUQttR02TS+EBFTee67Y0xc/iEC2r8beTnyNG5FFDOSAX
	Zizsy9nyAcT/FBBHXe9ETWwwUq/CBCOPlM3Sz0YrPcwLUALHvuFrXWW8JunwOKOBz3MpivzWwcA
	LQUJ+DbyIx0PaUIGnaXCTJgvBDS53buD/8VmwwbbqGD5qYCYrV+yr9b2tnlnPohWtqth29Xnxb1
	eWlYyCGAk+2Dgj+g62wkZzRnR5Ut/JHJ707//BZm1nYZ95hPl7QR/TwAu9wpBBWHvguvJ0PbJqZ
	65g5Nxmw0jo+DYs4EF0Vy3OYQZf8Jz4HAWggNn3NC53/UlOZ6JJPoZQvXiOHKx4+ZUSv/mmBjpY
	LGFrp7ybDVQf3dyY+Mf372Kziy+86ja4pvqqN6AMGa5fYoeopV855uuocP1ajvcA==
X-Received: by 2002:ac8:5e52:0:b0:55e:e89:9d79 with SMTP id d75a77b69052e-55eab5c43bbmr42498801cf.52.1797117519591;
        Sat, 12 Dec 2026 15:18:39 -0800 (PST)
X-Received: by 2002:ac8:5e52:0:b0:55e:e89:9d79 with SMTP id d75a77b69052e-55eab5c43bbmr42498431cf.52.1797117519072;
        Sat, 12 Dec 2026 15:18:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Zhendong Liu <yzddmr6@gmail.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Miaoqian Lin <linmq006@gmail.com>,
        Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/msm/dsi: Fix double put of the PHY device on probe deferral
Date: Sun, 13 Dec 2026 01:17:49 +0200
Message-ID: <179711279322.3092400.12305955065453121556.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127-upstream2-msm-dsi-phy-ref-v2-1-be82aab71166@gmail.com>
References: <20261127-upstream2-msm-dsi-phy-ref-v2-1-be82aab71166@gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXzYzW3WdzBrg9
 czjV+mwI1iWHZy82P2ScJCv5jQ7nCJociItXmoBY+c+X6OlrFA0q+uDKnE6OuAS8HCzpFkltELL
 8VrI1uy//z9IBPH8uhrDsb84lixbr/vQmL44uzxy8zy1wzzsD8KqoOLJS3OT2Buoia/beQW0OQD
 M5xwhiplNfxi//QaoEWpiChO+note1NO4NIgUz/MYaq7g0MFaIrKhmuOd4RtjMnrKCnc4tZgZnR
 DT3nN5yFBkhZ6j11P8e4aSpw0zUSbvFXrmPk1xAKoyo4p1zB3meU4414GtBliCu4DApYHXqZiHS
 aYsCRqyOUlvxfjRaxBUYvEfHYjyYwmLCFciBgmnczeoZjszufF6oZ7I/vCD71JhgP9ybS8ioD9V
 RhGsA7iiFgCyRxxz/95CvWUEYNPYPhGIp+xaxl3x8h/zfkk70/GfWQEj2vqlCSCNQQKtC+61FaB
 hpTcH53vkYR9nWnY9zg==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1dd650 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=e5mUnYsNAAAA:8
 a=oPjNpEVOrg6OkQjzHwMA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: iUsHnE2NW8PsFgD2LjZNCojdHxJQb66J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXwCATrqn1SuNJ
 0UbzE2E0/31d/MsWfjk87eOq15bPzM+uApWd+iGyUk1lMHIbd3N6lgr6v2Vb02xQ8hF9Zt2RxNt
 kPQxr205bLuWM9Pu95uCFb6hHF90G4E=
X-Proofpoint-ORIG-GUID: iUsHnE2NW8PsFgD2LjZNCojdHxJQb66J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Fri, 27 Nov 2026 23:24:37 +0800, Zhendong Liu wrote:
> Since commit 6977cc89c875 ("drm/msm/dsi: Fix some reference counted
> resource leaks"), dsi_get_phy() stores the PHY device it looked up in
> msm_dsi->phy_dev before it checks whether the PHY driver has bound, and
> dsi_destroy() drops that reference. dsi_init() calls dsi_destroy() when
> dsi_get_phy() fails.
> 
> Commit c04c3148ca12 ("drm/msm/dsi: Fix missing put_device() call in
> dsi_get_phy") then added a put_device() for the case where the PHY
> device exists but has no driver data yet. In that case the reference is
> now dropped twice, once in dsi_get_phy() and again in dsi_destroy(), so
> each probe deferral for this reason takes one reference too many from
> the PHY platform device. Enough deferrals underflow its refcount and
> free it while it is still registered.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dsi: Fix double put of the PHY device on probe deferral
      https://gitlab.freedesktop.org/lumag/msm/-/commit/0aa12ba88813

Best regards,
-- 
With best wishes
Dmitry


