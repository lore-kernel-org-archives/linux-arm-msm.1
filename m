Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117491;
	b=AFpKtZQNFhdR0680YbiCB1FtMOmVFEMTN7FOe4aLqgEVUV+qFsBq+ZE/7YCEbpqu5NJ9
	 +3Dr7lrpNU2z+aucJtr1LViAoxMab3E53c6zFjHBPFZUOVm0OzE4vTBBJnAVPu8zOH7GL
	 VGClqm37/vyyYzhIAX7CfyUPp6AfRi+ENp4ngzbc4FoLoHACHWXOORUooaKhwAtrY/gFV
	 s2WhGbwwwxJ/bRv4DGCerdTItdXKuFbiCEnP63t3Q6xVou5XsCFA0k7qy00OjbVj2/hdR
	 ByFfb7FBA8ey3A5lEps6sST1RM6Pz5mscjSv5MQWys+a6owpNT8BIhz1Asppe0K0grw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117491;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+0q207Akv5VZKUKZYfanZXOQJtFafKZTp5RzLiRIyw8=;
	b=qEUj53dXEJKAguuCi01/RNkFN9FMxf+Gw16PpmUs5JmY1VbxPucSPNuZ/8kQDL8uu2Fq
	 bRjZ6RZZ7917vF+w73P2Ovps8CI1xmwF4brddx7aWVpcWiiLZcoeGdE0H3ocHueLTmQSO
	 ARa1QWLdcPmFa20+oCTfCeEOAnEP0ucQndf/aNxZgOUib8Ta/6VeTjjVW4ZUOkG4IW79Y
	 9SC2bSP2wEiYmxUrmpdJ9CBAGQfMYhuh1aVY5LzjpAZoo0JEeFdS0tZEiaGd8YbkPuiVy
	 AsP94tGUxhIIU+ZvrwL8CXiK40nslMt5C8ke71+KcE1RFMboFEEkhV+widClCa2GywQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPLScewj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mhwn2hnS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D44606A336
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D44606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPLScewj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mhwn2hnS
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaiGW071454
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+0q207Akv5VZKUKZYfanZXOQJtFafKZTp5RzLiRIyw8=; b=QPLScewjt2odRdRl
	sUABCwauszpFT/NobldlbJh9EcjWkPcQR5g6JidiOCJykXf+0ryD9TUOD+10kRhT
	XtIKllhwvoPx33rtxO8064UzDD2VuSwWQTZuJ8MoIRqORAhSi+FzKyNvKFKoGMWq
	DD8lYWvc1LiLOyDhyWyp2BvusT+R4felNO+YK34SXfWEOw9YTgsK65qMf/Mkbdp1
	IAH87qcvjJalqWY2lx27vo9ggpr46laOdv9XrSCjgrI7+MfPZAkU23bHnb9LHCOo
	XimdC+J6psBw+DHpURdeDGi0UgPdIrvb7VLzY17Njn8U2lyn3MlgrCtqH5IHms4V
	jgqwhg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhksm3a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:09 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea8213ca4so8415141cf.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117489; x=1797722289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+0q207Akv5VZKUKZYfanZXOQJtFafKZTp5RzLiRIyw8=;
        b=Mhwn2hnShKNYPa8L0OvZdXAtk2iOcfYVGlcrZpNO3+5lW16XMNCagP3ndDsqEhr74J
         QZilPm7Y4ECViFIvqtem5k1gwzPeGau9gklblTLcmxejXqp/Axu4LA8EvaktbB26ME/v
         PhLB91jkXDIlL84VUbIgjlUGNMg6du6MHjii/FM+/h0ZdVTl1XuS1nHrFDC+ltLXe2G1
         D6Rx3yl5vE3ctcBpGJ/Xrflh4RBt1UgdGYy/tsdLNoVhpJZ7sfxWZDq7nHOor9mnsuFO
         Km3YFI0TUIa8TSbJlfpYicoUxPWLzQ3P8mvYoqXhAorx0TdAMmzIY+zBzGjft64hrkfb
         WFog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117489; x=1797722289;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0q207Akv5VZKUKZYfanZXOQJtFafKZTp5RzLiRIyw8=;
        b=1N10KahCs/8g8cv9AmIXNqvfDAoFXw2g5g2ECqbi6a1F/19GJrhfX9YpJGV+CkOice
         IfNOKDOXaWVNBQjIQzUV5r85KRa5wA69fxQ2Banh8m8Mf2mblfy36bArzAIWlihGjOT7
         dr3I72Qhr3Wd5LTztpnlWDEtNOwnWt2tDqKFnRoCSiVB+qsfLVwTStOtjf4f4ILzIt8D
         bzZIgjvb5HxQExxKRQw6FXpWinsBfv9msSDhdPf+DLo4a+1Fjwx8L7JLG7pjHHAybJGy
         irjU9l30Fwle4LxNwLH3JDnTPZJWLr7N0P70iROAEcn9KNfPalZfSFEyx/EiUgc/z2e3
         X/qg==
X-Forwarded-Encrypted: i=1; AL+hErHVD8XNOL7qwKYqapt1VwMxqpGTTCbCHcb6BDqKKK+Ae6ET7h7IsYVQ5VTZiE2Q94EYJ/UjYsEgKkaiFbCu@vger.kernel.org
X-Gm-Message-State: APuU4Z9LS6PWi3n02EKkZyZMsM+tDyes8sq6t8uQpbPHzJIiKYaJ9Hm6
	Me2b5HA/RRbS5MqfIKHwHri/LqSvsnizzsVLI7N/lTKp8AZtJub173TRYEwW0CB1ulSC70zN7OS
	cmBq9CrBzEsGusmh/lrw74C0PMrgRgsdazQLmdaTwmOcyPpiwppnaqnI/+rDQd7cE/hwb
X-Gm-Gg: AZFdTZeLsS96+yIdbwBGeJkp12FVIksgEBJZbNVFX+s0bfYLbo+bCMusmH7AzrNY90d
	I+HKnDJK4+jbYCoNR97JQ97tY//wg9nbekvjtRUuvZL9DX1tMAhFNo+M4nalUMVyKkxUhi4h0n4
	L8uLcvekzXZ6MDCdXW3GRGN3uboD93B0YZ2MpvDqFZJ98gDB4wblu5i3zLAWSKLVfMX1fONZ1rf
	orDyUDlkXgdieECafS+KlL4zx+lLQoxHosYJG1vWEhgF6gKMXcC6CvQtqqn0znRPLxWOCJzSoO1
	O87HubIZPtpgDx4fNFsPh7Z4qhlCmTrXZNP5j8Qr5O+Ug0TzaM/VONjMTYHroXew1fQt97ECDmX
	eliX+a7ZD0Au5qzIMHKXJffBtIxpQpwJNICXdmHx5Ggno9kINB4ZreYnb3vQ1zBq4C9b5BPSUF7
	qjUQod2Hlv+irn+2qy1AHU5x4T21dms2Ly8yNX6nI+QjPfKaQW8UvpJ5e2TolBqw==
X-Received: by 2002:a05:622a:1a92:b0:55c:5ebd:8824 with SMTP id d75a77b69052e-55eab5e141dmr37266731cf.71.1797117489114;
        Sat, 12 Dec 2026 15:18:09 -0800 (PST)
X-Received: by 2002:a05:622a:1a92:b0:55c:5ebd:8824 with SMTP id d75a77b69052e-55eab5e141dmr37266351cf.71.1797117488711;
        Sat, 12 Dec 2026 15:18:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Michael Burch <me@michaelburch.net>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jun Nie <jun.nie@linaro.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] drm/msm/dpu: count the pending frame before kicking it off
Date: Sun, 13 Dec 2026 01:17:37 +0200
Message-ID: <179711279326.3092400.11752584656679931505.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261013172703.12273-1-me@michaelburch.net>
References: <20261013172703.12273-1-me@michaelburch.net>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX2ov1owX9GTWV
 a0x6VqP0KUP0nh8BxGtEOsvXAFlI0I/SyERPcBUBx5pqqrJ/sX5HLca9CFFY+QTnZW/OCYRXASH
 DrdxAyN3FV/pd9e0CVqtSTV8Fwecp8s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX6ygXSHCx3cWb
 rHzkAwk2w+y/rISGCO8tMWQBNpHuAjdMY0y2njwWmTNHVb3lMCDiqHxT4zs5+16pEUP9+kYOypd
 CG+1HrcG19S7wC+imZEou7TOpUNUDMIzoXHV8sz+FvOTUJu1eegwmAnUCWByMtP+7FnE1RhZHSW
 vtpiomUbw2SFG6Jp0diGKPOjMqr4Atc1fEkrHkl/nFUrbXHYGOtvK7k88t5GC8W0Q2FWp0R1kLb
 oQ2RVIwq1Tu3TwBNE7LdSt2E3JH5QjvYU839xLxf/u+I7MROI2kfckXajSEfFx0/liaPrwpYzpV
 kzPg7H+6ePdA5FAlYgafmNIdCTRCS9lzwaKf3EuLWYwWw4O2OrFwCGxwksLEY/IVqYUgOJp4h8L
 b3PBzVMr4rmHfXYXqNQvvVRNM4fI++JHtePzCWek+FHFaaz9TgRzkSI0eZsudWhy66LUAzCh6T/
 7CZWLk0ubv/r3H/2Z4A==
X-Proofpoint-GUID: PA04L_v_tzG1CXBv-5shkKglKZSPrzKj
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1dd631 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=e5mUnYsNAAAA:8
 a=A7Sr8COCatPcUnOWD_YA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: PA04L_v_tzG1CXBv-5shkKglKZSPrzKj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 13 Oct 2026 12:27:00 -0500, Michael Burch wrote:
> dpu_crtc_commit_kickoff() increments frame_pending only after
> dpu_encoder_kickoff() has sent the frame to the hardware. If the frame
> completes before the increment, dpu_crtc_frame_event_work() sees
> frame_pending == 0 and ignores the frame-done event. The increment that
> follows is never matched, so the count stays one too high until
> dpu_crtc_disable() resets it.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dpu: count the pending frame before kicking it off
      https://gitlab.freedesktop.org/lumag/msm/-/commit/656e6073024e

Best regards,
-- 
With best wishes
Dmitry


