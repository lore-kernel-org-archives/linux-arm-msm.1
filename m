Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117474;
	b=yAY37wESzSQDhetGVfeYt62vioV+Eo46D4M+e6bkaDlUG5LH50Dj/PUl89XufAVkwgc5
	 o5OkEK82c1NCrVKc0NqEaxbdXHShyeLx/gPbparITYWeBm5IfHE3P4vmj4skDBqUsmA8+
	 R6eMjNjk5DH5ymM/BtDf0Vp4yOKDhJVYgrsT2nk8mccnZsQ1GZRtvP7ZD5DZ7PayJaSLt
	 Sc1NdunStnz0yIzwI52QADmQkp660ogq1VxvUXBI9YEOY/MWaWkrEwpWyew43bhvsOVjH
	 CvEnYX6q5wQRK6HmKj4I3Vk6cRYn5YNkU5MRLSdFIyCEPRC1LEzQACyP6caTAIortmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dZr4G2AZt0QlYs7ohPrjNHLV4tbc6BZspCycqHJHisI=;
	b=E2bo8mnrKi5+HBgSpPO5QrGT24M0tqb/d9+f1Vx/T0GdE38Nw7HTkEwmIKNp4ul74Tev
	 D5t+8a7/UPA2/mYvSRv+rW/kxqheTPuhuYjfzHbwr5OwCTOjZvEggm1kKG8BG6/+2AiE2
	 ZxOxdz32Nc+jRUuAOONGOJRiS+SFNtHhTT/iD7LfbH/AfrMMTxennWXbFtkzfjDaWKBry
	 tO7Hx/3wRoLYnGEWM7nM8rMysOBNtzIDzeTeHhx7zY/ygrB9YFHo7BoZkt6uRikz1Vl8R
	 T4GMEWkXVK6ll0BrwVIX38RTVOqvnbC89FraeBc5ndSosmDLqvxQlRaw0VQi7R/kYKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JFpYjcze;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MZVFSJz7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B41D606A33F
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B41D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JFpYjcze;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MZVFSJz7
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIdsvB874035
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dZr4G2AZt0QlYs7ohPrjNHLV4tbc6BZspCycqHJHisI=; b=JFpYjczeyZz/DOkU
	K5bJZCgdMmgs4hYCxbvQDq3Fz9PUo8zr++ZIvdojV7iHAKxCR414Cc6TV21VgvHt
	EPQmWGnKkPWGy35exudIaB6mf3FzvzSgEVeC+6tSnOmCWH6Fnmq105g4w3OHcKal
	ck98JW7Ps2J8uKzOK6xqgTg2hbfY1jLFWraw5dxbVqL2uowx+wefPsibKvmTQcuM
	KYJPw45UspxOluOq36fw090fD7vWXq7lAzrymNoachIouMmYGjDPLV5Xunf5Op8g
	hhyuq4gYUQ1NftUmOMVDvQh0Nls+UbIz16qVn8wbQjfdXNPKpEBS9GdZfKBFHxr8
	01dknw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv9maw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:53 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923e7acf45aso36436606d6.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117472; x=1797722272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dZr4G2AZt0QlYs7ohPrjNHLV4tbc6BZspCycqHJHisI=;
        b=MZVFSJz7ywHZENAXqRRq2eFvmUulavUxFUEW7hp50DmWLQEDuB9kjnwYY8SWUSL68Y
         lQaFsj4e/fWdFdU8QaylIj7641jpRbOBMU9ekgpEBYESXgyP7lcstmjhBx+Bmt/QlNNu
         l4ji/p/e7+iF6joW/jOVAOwADL90SPj69aTB4ye1MOaeu2m15E9ST7kNxB98KtySxO+j
         WhTgzau3IRyE9RJstbu38EKWWCIL1uQsBZTKx/1jtciUD7tyOgnjUTTqvO2px7QwvzUT
         fviqS78nhQxVMMw6Ru6Llr3zGG3xihivahOAKbcYdHqxeLYxpdm0bIvqEhqlM2ZDIF0s
         7JoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117472; x=1797722272;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dZr4G2AZt0QlYs7ohPrjNHLV4tbc6BZspCycqHJHisI=;
        b=jSrmufSOiNnEJ4+VkaIaUwx4KxHqVkmUzvzGR+LDRYd09COp7huPRES+irU3sd/TQq
         3+WknPVKKSA0NDIgo8Ag/q1tkH311qpDZbXtR1Zk0HGtICgIUhz0V3MGBATxDmYASSB7
         PGuvM0amfLK8+AxYs+heUu0EiqZghzmk/UXyJhRkllasOxR55hEGHgewmP5YmhnBC1Zt
         K28ydsaZnr82jMFfsWmpI2ijj8oNQjyqztVr8PnLGQWjPLl2qYJujQWDOuKeyLuGcYW1
         q611H0EZtBNyhSZnf7Cp6o2qN+VHHzLEhHQ3tIR9RrfDIAfoTV0sZPKfb5U3nuRgaH1g
         sPLg==
X-Gm-Message-State: APuU4Z9S0I4V7bVPy/YWuSw3K4nm7eCevcNrLgbjLYprN5xbprCVXJ/L
	OJkW6UYsA7zPOXUVvUSZKcZ5zPB7PWxxNllZO5krQ9zJ4ncuYtqOwgGPnyDSYE5BJjH/VNF+hfz
	GQmEshUg/j4vt1ppZkxVBREPDfEReFmj4D0v8/UMzeFo+NDzNFVAnLwVoOFQ1j+AYD9ubmer2KK
	BO
X-Gm-Gg: AZFdTZdDGszMxdPuIjceW4/u8ACjLoXdr/IsM+F5pt5OGA08oNr2wr9d+rD+6k0j8zt
	tvbcND7/7SwNGHCXXk4dr9kWC/Q0NoaKsZkyvRs75UUhi1uHiMo1IqLNCI4O2RLZFhQVQnIbfb/
	uP083wWvEvnVfxKh1zZOhFWtoqSlGhKYG53Oj2VxQWw7HW6P5Aovg0jH4GPtBSovpO6tZOoOQP3
	DNtxCLUh0aIMJX3iuI1Ybyg8Q7YfuhpnBmArz8zTV/Fg40oKXCIDJZ0W9uNA0+8GPN4V+5zp+Gc
	n6Ckk9h/WXgpzPI5r6G6B/8P90gzm3eZs5hkEvZzdmhD36xH0UNeWZh6SiO5+HB1Kn4K1xYt328
	hO/PPUAoqJS7JRQDR1Qu3zE4aI7gx3+W4S2JiNmZJeiFUBpw+81gYBkrpnT89lKkkvVTAHgDmNv
	gSbqwPOdU9mpiJwal+lZuYjW+h6n8mcnnG7lerUA7pt4TI+2h5Jj3HbPeKxc3T/w==
X-Received: by 2002:ac8:59c4:0:b0:53f:8b6e:5380 with SMTP id d75a77b69052e-55ea9dcbbe7mr46060551cf.62.1797117472240;
        Sat, 12 Dec 2026 15:17:52 -0800 (PST)
X-Received: by 2002:ac8:59c4:0:b0:53f:8b6e:5380 with SMTP id d75a77b69052e-55ea9dcbbe7mr46060101cf.62.1797117471729;
        Sat, 12 Dec 2026 15:17:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org,
        Jean-Francois Bobier <jean-francois.bobier@laposte.net>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Xilin Wu <sophon@radxa.com>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Saim Shujah <saimzst@gmail.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] drm/msm/dp: fix dead link-training fallback on Type-C boards
Date: Sun, 13 Dec 2026 01:17:31 +0200
Message-ID: <179711279328.3092400.8749445110410623209.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261005131432.22840-1-jean-francois.bobier@laposte.net>
References: <20261005131432.22840-1-jean-francois.bobier@laposte.net>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX8UCZvtZtKeQb
 Ag2bWb841pcXj5v5R7XFSpo6azThHKdwKFLePXJjJuvrwBv75Ux+wYk/zD4/UX4yatPFe5atEqx
 jzFsVEFIxkxGUa8wS1sNPys7x6232Ys=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1dd621 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=e5mUnYsNAAAA:8
 a=ACWI2y4SnR8zVu6jafIA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: pMLaRGj6vFFVTaauKWfNwcYoBkXiRQYT
X-Proofpoint-GUID: pMLaRGj6vFFVTaauKWfNwcYoBkXiRQYT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX4PeXIt2hzuLK
 M5xjL9t4xMYA/LZ3H1X/ybRHBop5Fg+hM34HJ82e8AdrSwdnwwqe6N+ZXept9QbQCoIPL9ns2Pd
 jiJajPCXS9QXQ8KQzr9hspqv24Gne1ebTkBVtg4JFXKfO3iwLL7rXBjywHlKEYQQQboxsYAimtM
 ED0Kjaj8lzPVf6gW64vte3yWIHEkUqVEWvTbehxued0/XpgGrev4h+L/YKfXj3IxT6dOA3qRgVz
 s/yL68X60YuJ35ocFzOV6WGoYZkyzU24K0NJam3o+jtMOtAlCCrk8Jv1o6SsSKc2EQpnjX/GJXV
 TYoeeK5qmTYeLmxPFJ3Tb3W01q0e/gSxysZSXfGe68k8qsraxQDBIhaLSgLP46NOPTPVTZ9lxKO
 eccPkUyrhs1+z1ZbnslbewV9idLooJAHuDQnfLpZA9WuC2UW2UN460k+3ohdRkqm1zWKT+Iz5Gk
 eYxuNtJ0dupnoJ9/jwA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Mon, 05 Oct 2026 15:14:29 +0200, Jean-Francois Bobier wrote:
> These three patches come out of bringing up external DisplayPort over
> USB-C on a OnePlus 8T (SM8250, msm DP driver). They are not
> device-specific: all three are bugs in code paths that run on every
> Type-C DP board using this driver, which today includes the Snapdragon
> X Elite (x1e80100) laptops as well as phones.
> 
> Patch 1 matters most. The link-training rate/lane fallback in
> msm_dp_ctrl_setup_main_link() is dead code on every Type-C board, because
> its liveness check reads the DP controller's own HPD register, which
> never reflects a real signal when HPD arrives out of band through a
> drm_dp_hpd_bridge -- which is how every Type-C port gets its HPD. It is
> latent: fallback only runs when training fails at full rate, so a good
> cable never exercises it. Found with a cable whose lanes 2 and 3 never
> achieve clock recovery at any rate.
> 
> [...]

Applied to msm-next, thanks!

[1/3] drm/msm/dp: don't gate link-training fallback on the controller's HPD block
      https://gitlab.freedesktop.org/lumag/msm/-/commit/1356a1657bf6
[2/3] drm/msm/dp: don't log an expected link-training fallback as errors
      https://gitlab.freedesktop.org/lumag/msm/-/commit/ba77f0680ee1
[3/3] drm/msm/dp: validate modes against the trained link, not the sink's claim
      https://gitlab.freedesktop.org/lumag/msm/-/commit/d0fa875da621

Best regards,
-- 
With best wishes
Dmitry


