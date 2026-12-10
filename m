Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916629;
	b=tw/GUi+liJXqrC5/XfsZtHjTJf1Sq63uRiZGkIzCGKa/iJpYwKb6DMLqAmDgKpWiOTee
	 IalU8+HU/7D3liAuDf3mo9u/ILJK2lpsEXTI1glDv/D9EBaFUdCsvdf+OpEsHlfBggwg1
	 QLmN0sdA9MHKdfeRSobtqA01RUS6L4aRkaoE2GKHg6SYElzGUTvbquFknn+I19fwNNCy1
	 rJ2mAmUhLmXFns8pJE80uJgs4B2EOD/jK1fqIe/0sMDuQJUiNojT1+gHj+TYLJ5xEdw+1
	 t0rov60AS6TzyKepgSeShpZZXefa0vwrLJe9Pq7UvWMkuEIcWatz5/VcdeNLCidGtvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916629;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YNL6x+GeqsDw87DQEhwJR9/OHn9VEhstH9p0uwLLFc4=;
	b=KAjaozpM2GLDTsLEiH2BvN3SQZqDBq6DIA+0HLhmakFJvs0ygtamHIYoN4w/gaGtGT+h
	 pkD+LrK88j2abqk+Q27t3Z3EeKGGIcGr89KjojSBJyUoVp/BqMWr/uoAkXeZaC91g+oCo
	 PTE3BmOxmqMJ0RthN/a2SyirDx6GX0OuSRm2uyvg+5CLjppCY99xfs6ENoRPIy/LRC5CQ
	 rLKyht6iQVagro1Ps7fMdbC7xZmsf7ASNuYeptHeXi3LWi8Ej2kOI0kPU1j32thlyeY7t
	 IZLORHldsKVIbyQ6MZR9jrxQGbqL/v0PHTbAABjamkfDgenvEvoQmcR4ugaPk9t1XuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cMYDq+le;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cs6D4h5+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBF0606A33A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBF0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cMYDq+le;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cs6D4h5+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADET6v3749417
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:30:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YNL6x+GeqsDw87DQEhwJR9/OHn9VEhstH9p0uwLLFc4=; b=cMYDq+le6/zp/V0J
	3uYDOWGTia8uisbm4roMgzHJne9eVj+EJjtuEUhHF+n2zjeNQ7Pw4hAnqQEdDsGr
	ROlrwbjhH1jCyfMV6Lnc8Ncl6BmrjjV3gQSxE41VuvIiygs3KMYfj3fscM31Rca3
	1nzI2a/BVZwrOJQFGMi1K5vqB2EYTDsg8/YagZty9hZbiYcpuGZquKeihQetM6TG
	sfgBhkMgic2a3B3Vkjsk/jtBkE83X1y/7z/uaN8HriImVdzdkaH7GWD5oeSlCT7S
	k4e3xb8qQBQZMgl8L2V4jakgS2A78FUXmvqkTvMqWrrAteXgo2WHg3j/UlvZQsXE
	Lwxlow==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnphv1s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:30:26 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2e7fa9fbbso4551137.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:30:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916626; x=1797521426; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YNL6x+GeqsDw87DQEhwJR9/OHn9VEhstH9p0uwLLFc4=;
        b=cs6D4h5+LhsU+oHffpGuIkFXTBM0ox6ZV4h3pSCOr2FO5HDh2TS49qxdZCH7KBg6xT
         7C2GtLhzZTe9vpKGZnUMEEszh6QyP0VZTQWCRFkViWJEYrCjwYdGdlLdkUQsngjmBGR2
         GXdqWkNZuZlrYwbP1Hi3d7RSEqYDZzhlMYQV8S6HGG+yUKDGoT7oeF3wXwgunn6eKpo0
         khXwqvjgigpPcYseKzmFX99ZCQ8RuJKGCE5EfsiEBDpSFWEytvnOXwExmTLb5YrOW7Lx
         +d7pitIWqBkIxvEHaVbmXXCpYI24TsVKSue8q9U+SRZADEKIQGrlOrR0sFG+rPKnXbRq
         +PSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916626; x=1797521426;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YNL6x+GeqsDw87DQEhwJR9/OHn9VEhstH9p0uwLLFc4=;
        b=ft5CNPkH0ikvhZ1yOiloXHlT+/TrHDLL1t/gsuApouYtgm/drkZNajyMnZKGXi5tc/
         MFKt210o9ftHMwwv6Hj51iNYBO+ol9THaZ8GP6qqcmhgbGGcGUFyVIq92iN5l16GQYLX
         8Esj72ePymgE73bxD9oXRA+kWjRcDEF/ZW5DzVZSjzdm+SWDjSUqyU2viFqGYvbaByeq
         8Q/FzyjScvQzbcfY5SaGCuwkVx7MWYRcG0AiGHKp+19O/P5a398Ioc2DJ5RrZUALpDJ7
         YmbRKI5V+v4oc1ASlGN3lxmqD/FLATo5aOvwws/hwCkpjCvR6OuC2miV2h5RJW2tXW9k
         QIlw==
X-Gm-Message-State: AB4q+uF7UXY2eXnXgYE7e+SP7bOxB7u9i3rpPv/3WxKvEbHC56LrduML
	rzYagGrLxxKQHGMGybTf8aAq5mO2v+zijCJr12EihMtl60EbLB3e5uqTrnvJTlyLeNiG5c5mGh2
	ioJ2Yixer2vo509KshgUgpzIfjg1I5h5wiOrQDSoM/I0qcPEHLOpNieipi0MLubCwFotz
X-Gm-Gg: AZFdTZe0eMvC2o3fh4zrEhfS1+3p+p8Jhudzrt/Sn9Nqu95F6GriRJdNnWgsQepGtnl
	cgzzmZ0HkEt7hJTVnAyKEwrAzGHATnuH0no9ZXCtmMCnWlPooXEdM5wraUpLThS5sdjACb9iHcl
	noV8OQFjz15hmj3nVgTQfCJwUj683gWS6e1EwV1Md5veToePHoXFWkQ5lHhcDm9/BTX8NEdgN1l
	J6zrvXFIvpINLzHKLsz7ykmbqqH7GARJTAx84v9FyD9BMaxMLDTfxbvCTJFynEqOnaiuDKqLv6c
	TI2g6FT6JLlODHQotxnovW2qPhPSlJPvP5meVobFj4LaLSiBO/knjMoq1XV1faSToUkoqcHMPsF
	nYzDoTcDlCRXalZG7yfhYUJ589X2KBL+BggMa5Rw35vYfRZyS/veVP9g3
X-Received: by 2002:a05:6102:950:b0:7d2:d876:fb3c with SMTP id ada2fe7eead31-7db5bae2810mr1817367137.35.1796916625814;
        Thu, 10 Dec 2026 07:30:25 -0800 (PST)
X-Received: by 2002:a05:6102:950:b0:7d2:d876:fb3c with SMTP id ada2fe7eead31-7db5bae2810mr1817318137.35.1796916625003;
        Thu, 10 Dec 2026 07:30:25 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm8656755f8f.15.2026.12.10.07.30.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:30:24 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:30:11 +0200
Subject: [PATCH v2 2/2] drm/msm/a6xx: Set the GMU up again when restoring
 from hibernation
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-2-8926bd171780@oss.qualcomm.com>
References: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
In-Reply-To: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=15617;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=6XAm2DDKzeGwXbpboKAL1LsRii5KG1SJ6IsjBUw5N2c=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGsWKmhUenmInQJHbr+n57lO/WBFx0N60jl6iC
 lXicrkdEseJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxrFigAKCRAbX0TJAJUV
 VmW9D/wPX6p7MrpFTRCPgq23lzrJJqLWNOFoU1ZaPDnXVuSe+QbFhqJCLUxUSxEaBCjAmX/T0G6
 TSRVKa7LnANa6ulvitJLZ7N0BnhD8uipaUPbQY6B/Huw+mDq9Gp89HxnJqPkMWeDWPYIxtJDl5U
 U3/3xsRKoW1Y+vYjk/f6XQDuTMnjDGwfcFQ5lfL5IyIdj5bp5qBWFM2Gq82a+zG32XiAFGEELcf
 6g0OGwUV3MkSpQOiBMZEHPg1vWIGwXE13t+7XzVlT3LTNeXRPqZGrT563CTdutHe6S+vpulVsmR
 AiuKnNQzS5MbW7LQ2w6C5YUgogslPJGo3VLkKd9iEcgQivaM/GHuccR7CWqPlUIE8xEMbWl6lo1
 +uxG3F6+MccTHRLXZ67LJwuMp/8XxlrSYjBUWKki0jCtSBEHxBshucLKJjlx9Sk7aBq6OPImDPB
 JyzqDS/9Rfy+oGSPMcJMHfJcQbIQxI1a8/xbb7m6FszIlrwQWenoAecGoBFObJzYrYfNBbIfNBz
 QYArOXcdSXTeLMfG8fqqqgT/L52yg51FEwbg81aBrvC4k/EssCgkVNsNcL5G1UTBv4WWdlEBli3
 o7vOPCQBxZI3LxGJXEwzFhFNKmFQHeqEy5SC5AzvF2ctADNKbQyBqZY+2kPitHVaMiSl9JUrEQx
 7zE/5Faoq6T6Twg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX5fTWBiT3eU5N
 zbLJlo91wyYfxNqCtZda39WP6pn53g9iI/mD9aNeZqKDOo7i8FY9sXHcltDqI5B78RBk/BmRei9
 JaNVyjFWez+3w+iNrVgO7Z6OMncSxmcU0JQItF3ur8SZfVv6pgBoeoUgWJxKOw8WYRpS2wN25yT
 uWpOnrC1P/P4Eg87ux+hHCPNCR7mFjVpZxg3dOYYXlpSq6u1AsNuJXva4OE+BxvSencykykXGpn
 IexsV4s1YipiovivNEi0oy3L3Ht/X3glwad2f3nsbOOTyqeO8f+ungEZ1d7fMwDOunZjr4GvFvC
 dpqpLjE4xusoCN3MTN8vdVDP/fidiO7KaT0kAM8HqeWs1ZWUpe3PJvh56twNULUEh2//UH+SgUa
 Lea67cPQYsXP31lu0XpAuhucGlozd/0BP+cusQBwWwnki6G4E164Q+dkQo3hme0bXGNXTzjS5/n
 0Y2ytfPcpZaGUaqQtjw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX+Nb3QNfe05x5
 AJ3WR/EibElI+FwNKFL6GqH9CCAObW3kA/0qXw75SnPM53ix5p6h8jle/co3FqHpy15wx4or0zF
 MrXKdkL7XhW/IYHUEIJW2rPNTdrrhPs=
X-Proofpoint-ORIG-GUID: dylfXPawAOxRrikudI8fYJ80L74rruCu
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1ac592 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=n6pRLYCeQq5FDIkaExoA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: dylfXPawAOxRrikudI8fYJ80L74rruCu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

The GMU puts the RSC to sleep when the GPU is suspended, and remembers
that it has to request the RSC to wake up again on the next resume. A
hibernation image is restored after a power cycle though, and the RSC is
then in whatever state the kernel that loaded the image left it in. If
it was not put to sleep, it does not answer the wakeup request:

  adreno_gmu 3d6c000.gmu: [drm:a6xx_gmu_resume [msm]] *ERROR* Unable to power on the GPU RSC
  adreno_gmu 3d6c000.gmu: [drm:a6xx_gmu_set_oob [msm]] *ERROR* Timeout waiting for GMU OOB set GPU_SET: 0x0
  msm_dpu ae01000.display-controller: [drm:hangcheck_handler [msm]] *ERROR* 44070041: hangcheck detected gpu lockup rb 0!

The first job submitted after the resume hangs, and the compositor is
left with nothing to show.

The rest of what is set up only once may be gone as well: the registers
the secure world programs for the GMU secure init, the RSCC and PDC
sequences that a6xx_gmu_rpmh_init() writes at probe on A6xx and A7xx,
the ACD state sent to the AOSS, and the zap shader.

The restore callbacks also run when hibernation is aborted though,
without a power cycle, and then all of this is still there. So only
flag the restore, and on the next resume, with the GMU clocks on, read
the RSC state: wake it up if it is asleep, otherwise program its
sequence again. Do the secure init again and send the ACD state again,
which is harmless if they survived, and shut the zap shader down before
loading it again, in case it is still there.

Keep the zap shader state per GPU instead of in a static variable, so
that it can be reset, and skip all of this for GPUs with a GMU wrapper.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c      | 167 ++++++++++++++++++++++-------
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h      |   5 +
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c      |  23 +++-
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h      |   5 +
 drivers/gpu/drm/msm/adreno/adreno_device.c |  22 +++-
 drivers/gpu/drm/msm/adreno/adreno_gpu.h    |   2 +
 6 files changed, 180 insertions(+), 44 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..2ef02f092bdd 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -649,20 +649,27 @@ static int a6xx_rpmh_start(struct a6xx_gmu *gmu)
 	return 0;
 }
 
-static void a6xx_rpmh_stop(struct a6xx_gmu *gmu)
+/* The RSC_STATUS0_DRV0 bit telling that the GPU RSC is asleep */
+static u32 a6xx_rsc_sleep_mask(struct a6xx_gmu *gmu)
 {
 	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
-	u32 bitmask = BIT(16);
-	int ret;
-	u32 val;
-
-	if (!test_and_clear_bit(GMU_STATUS_FW_START, &gmu->status))
-		return;
 
 	if (adreno_is_a829(adreno_gpu) || adreno_is_a840(adreno_gpu) ||
 	    adreno_is_a850_family(adreno_gpu))
-		bitmask = BIT(30);
+		return BIT(30);
+
+	return BIT(16);
+}
+
+static void a6xx_rpmh_stop(struct a6xx_gmu *gmu)
+{
+	u32 bitmask = a6xx_rsc_sleep_mask(gmu);
+	int ret;
+	u32 val;
+
+	if (!test_and_clear_bit(GMU_STATUS_FW_START, &gmu->status))
+		return;
 
 	gmu_write(gmu, REG_A6XX_GMU_RSCC_CONTROL_REQ, 1);
 
@@ -681,41 +688,36 @@ static inline void pdc_write(void __iomem *ptr, u32 offset, u32 value)
 	writel(value, ptr + (offset << 2));
 }
 
-static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
+static bool a6xx_gmu_pdc_in_aop(struct adreno_gpu *adreno_gpu)
+{
+	return adreno_is_a650_family(adreno_gpu) || adreno_is_a7xx(adreno_gpu);
+}
+
+/* Program the RSCC and, on older parts, the PDC. They lose it on a power cycle. */
+static void a6xx_gmu_rpmh_program(struct a6xx_gmu *gmu)
 {
 	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
-	struct platform_device *pdev = to_platform_device(gmu->dev);
 	u32 seqmem0_drv0_reg = REG_A6XX_RSCC_SEQ_MEM_0_DRV0;
-	void __iomem *seqptr = NULL;
+	void __iomem *seqptr = gmu->pdc_seq;
+	void __iomem *pdcptr = gmu->pdc;
+	bool pdc_in_aop = a6xx_gmu_pdc_in_aop(adreno_gpu);
 	uint32_t pdc_address_offset;
-	void __iomem *pdcptr;
-	bool pdc_in_aop = false;
 
 	/* On A8x and above, RPMH/PDC configurations are entirely configured in AOP */
 	if (adreno_is_a8xx(adreno_gpu))
 		return;
 
-	pdcptr = devm_platform_ioremap_resource_byname(pdev, "gmu_pdc");
-	if (IS_ERR(pdcptr))
+	if (!pdcptr || (!pdc_in_aop && !seqptr))
 		return;
 
-	if (adreno_is_a650_family(adreno_gpu) ||
-	    adreno_is_a7xx(adreno_gpu))
-		pdc_in_aop = true;
-	else if (adreno_is_a618(adreno_gpu) || adreno_is_a640_family(adreno_gpu))
+	if (adreno_is_a618(adreno_gpu) || adreno_is_a640_family(adreno_gpu))
 		pdc_address_offset = 0x30090;
 	else if (adreno_is_a619(adreno_gpu))
 		pdc_address_offset = 0x300a0;
 	else
 		pdc_address_offset = 0x30080;
 
-	if (!pdc_in_aop) {
-		seqptr = devm_platform_ioremap_resource_byname(pdev, "gmu_pdc_seq");
-		if (IS_ERR(seqptr))
-			return;
-	}
-
 	/* Disable SDE clock gating */
 	gmu_write_rscc(gmu, REG_A6XX_GPU_RSCC_RSC_STATUS0_DRV0, BIT(24));
 
@@ -806,6 +808,32 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
 	wmb();
 }
 
+static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
+{
+	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
+	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
+	struct platform_device *pdev = to_platform_device(gmu->dev);
+	void __iomem *ptr;
+
+	/* On A8x and above, RPMH/PDC configurations are entirely configured in AOP */
+	if (adreno_is_a8xx(adreno_gpu))
+		return;
+
+	ptr = devm_platform_ioremap_resource_byname(pdev, "gmu_pdc");
+	if (IS_ERR(ptr))
+		return;
+	gmu->pdc = ptr;
+
+	if (!a6xx_gmu_pdc_in_aop(adreno_gpu)) {
+		ptr = devm_platform_ioremap_resource_byname(pdev, "gmu_pdc_seq");
+		if (IS_ERR(ptr))
+			return;
+		gmu->pdc_seq = ptr;
+	}
+
+	a6xx_gmu_rpmh_program(gmu);
+}
+
 /*
  * The lowest 16 bits of this value are the number of XO clock cycles for main
  * hysteresis which is set at 0x1680 cycles (300 us).  The higher 16 bits are
@@ -1328,6 +1356,55 @@ static int a6xx_gmu_gxpd_put(struct a6xx_gmu *gmu)
 	return 0;
 }
 
+static int a6xx_gmu_acd_notify(struct a6xx_gmu *gmu);
+
+/*
+ * Restoring a hibernation image usually follows a power cycle, but not always:
+ * an aborted hibernation goes through the restore callbacks as well. Set up on
+ * the next resume what may be lost, and check the state of the RSC then.
+ */
+void a6xx_gmu_restore(struct adreno_gpu *adreno_gpu)
+{
+	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
+
+	if (adreno_has_gmu_wrapper(adreno_gpu))
+		return;
+
+	a6xx_gpu->zap_reload = true;
+	set_bit(GMU_STATUS_RESTORED, &a6xx_gpu->gmu.status);
+}
+
+/* Called with the GMU clocks on, before anything relies on the state below */
+static void a6xx_gmu_restored(struct a6xx_gpu *a6xx_gpu)
+{
+	struct a6xx_gmu *gmu = &a6xx_gpu->gmu;
+	u32 val;
+
+	if (!test_and_clear_bit(GMU_STATUS_RESTORED, &gmu->status))
+		return;
+
+	/*
+	 * The RSC is asleep if it was put to sleep, by us before an aborted
+	 * hibernation or by the kernel that loaded the image, and then it only
+	 * needs to be woken up. If it is not, it went through a power cycle
+	 * and lost its sequence too.
+	 */
+	val = gmu_read_rscc(gmu, REG_A6XX_GPU_RSCC_RSC_STATUS0_DRV0);
+	dev_dbg(gmu->dev, "restored, RSC status %#x\n", val);
+	if (val & a6xx_rsc_sleep_mask(gmu)) {
+		set_bit(GMU_STATUS_PDC_SLEEP, &gmu->status);
+	} else {
+		clear_bit(GMU_STATUS_PDC_SLEEP, &gmu->status);
+		a6xx_gmu_rpmh_program(gmu);
+	}
+
+	/* Redoing these is harmless if they survived */
+	clear_bit(GMU_STATUS_SECURE_INIT, &gmu->status);
+	/* The AOSS assumes ACD to be disabled after a reset */
+	if (gmu->acd_table.enable_by_level)
+		a6xx_gmu_acd_notify(gmu);
+}
+
 int a6xx_gmu_resume(struct a6xx_gpu *a6xx_gpu)
 {
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
@@ -1353,6 +1430,8 @@ int a6xx_gmu_resume(struct a6xx_gpu *a6xx_gpu)
 	if (ret)
 		goto rpm_put;
 
+	a6xx_gmu_restored(a6xx_gpu);
+
 	ret = a6xx_gmu_secure_init(a6xx_gpu);
 	if (ret)
 		goto disable_clk;
@@ -2041,6 +2120,28 @@ static int a6xx_gmu_pwrlevels_probe(struct a6xx_gmu *gmu)
 	return a6xx_gmu_rpmh_votes_init(gmu);
 }
 
+static int a6xx_gmu_acd_notify(struct a6xx_gmu *gmu)
+{
+	struct a6xx_hfi_acd_table *cmd = &gmu->acd_table;
+	int ret;
+
+	/* Nothing to do if qmp is unavailable, the ACD probe checks it is not needed */
+	if (IS_ERR_OR_NULL(gmu->qmp))
+		return 0;
+
+	/*
+	 * Notify AOSS about the ACD state. AOSS is supposed to assume that ACD is disabled on
+	 * system reset. So it is harmless if we couldn't notify 'OFF' state
+	 */
+	ret = qmp_send(gmu->qmp, "{class: gpu, res: acd, val: %d}", !!cmd->enable_by_level);
+	if (ret && cmd->enable_by_level) {
+		DRM_DEV_ERROR(gmu->dev, "Failed to send ACD state to AOSS\n");
+		return ret;
+	}
+
+	return 0;
+}
+
 static int a6xx_gmu_acd_probe(struct a6xx_gmu *gmu)
 {
 	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
@@ -2094,21 +2195,7 @@ static int a6xx_gmu_acd_probe(struct a6xx_gmu *gmu)
 		return -EINVAL;
 	}
 
-	/* Otherwise, nothing to do if qmp is unavailable */
-	if (IS_ERR_OR_NULL(gmu->qmp))
-		return 0;
-
-	/*
-	 * Notify AOSS about the ACD state. AOSS is supposed to assume that ACD is disabled on
-	 * system reset. So it is harmless if we couldn't notify 'OFF' state
-	 */
-	ret = qmp_send(gmu->qmp, "{class: gpu, res: acd, val: %d}", !!cmd->enable_by_level);
-	if (ret && cmd->enable_by_level) {
-		DRM_DEV_ERROR(gmu->dev, "Failed to send ACD state to AOSS\n");
-		return ret;
-	}
-
-	return 0;
+	return a6xx_gmu_acd_notify(gmu);
 }
 
 static int a6xx_gmu_clocks_probe(struct a6xx_gmu *gmu)
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
index b9e966e602e2..8f95e09d7aa4 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
@@ -71,6 +71,8 @@ struct a6xx_gmu {
 	void __iomem *mmio;
 	u32 mmio_offset;
 	void __iomem *rscc;
+	void __iomem *pdc;
+	void __iomem *pdc_seq;
 
 	int hfi_irq;
 	int gmu_irq;
@@ -133,6 +135,8 @@ struct a6xx_gmu {
 #define GMU_STATUS_OOB_PERF_SET 2
 /* To track whether secure world init was done */
 #define GMU_STATUS_SECURE_INIT	3
+/* To check on the next resume whether a hibernation restore power cycled the GMU */
+#define GMU_STATUS_RESTORED	4
 	unsigned long status;
 };
 
@@ -238,6 +242,7 @@ int a6xx_hfi_set_freq(struct a6xx_gmu *gmu, u32 perf_index, u32 bw_index);
 bool a6xx_gmu_gx_is_on(struct adreno_gpu *adreno_gpu);
 bool a7xx_gmu_gx_is_on(struct adreno_gpu *adreno_gpu);
 bool a8xx_gmu_gx_is_on(struct adreno_gpu *adreno_gpu);
+void a6xx_gmu_restore(struct adreno_gpu *adreno_gpu);
 bool a6xx_gmu_sptprac_is_on(struct a6xx_gmu *gmu);
 bool a6xx_gmu_scales_bw(struct a6xx_gmu *gmu);
 void a6xx_sptprac_disable(struct a6xx_gmu *gmu);
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index b28874ef9576..49464a015de9 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -11,6 +11,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/devfreq.h>
+#include <linux/firmware/qcom/qcom_pas.h>
 #include <linux/pm_domain.h>
 #include <linux/soc/qcom/llcc-qcom.h>
 
@@ -1134,15 +1135,28 @@ static int a6xx_ucode_load(struct msm_gpu *gpu)
 
 int a6xx_zap_shader_init(struct msm_gpu *gpu)
 {
-	static bool loaded;
+	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(to_adreno_gpu(gpu));
 	int ret;
 
-	if (loaded)
+	/*
+	 * After a hibernation restore the zap shader is gone if the hardware
+	 * was power cycled, but not if hibernation was aborted. Shut it down
+	 * either way, so that it can be loaded again.
+	 */
+	if (a6xx_gpu->zap_reload) {
+		a6xx_gpu->zap_reload = false;
+		if (a6xx_gpu->zap_loaded) {
+			qcom_pas_shutdown(GPU_PAS_ID);
+			a6xx_gpu->zap_loaded = false;
+		}
+	}
+
+	if (a6xx_gpu->zap_loaded)
 		return 0;
 
 	ret = adreno_zap_shader_load(gpu, GPU_PAS_ID);
 
-	loaded = !ret;
+	a6xx_gpu->zap_loaded = !ret;
 	return ret;
 }
 
@@ -2869,6 +2883,7 @@ const struct adreno_gpu_funcs a6xx_gpu_funcs = {
 	.bus_halt = a6xx_bus_clear_pending_transactions,
 	.mmu_fault_handler = a6xx_fault_handler,
 	.gx_is_on = a6xx_gmu_gx_is_on,
+	.restore = a6xx_gmu_restore,
 };
 
 const struct adreno_gpu_funcs a6xx_gmuwrapper_funcs = {
@@ -2942,6 +2957,7 @@ const struct adreno_gpu_funcs a7xx_gpu_funcs = {
 	.mmu_fault_handler = a6xx_fault_handler,
 	.gx_is_on = a7xx_gmu_gx_is_on,
 	.aqe_is_enabled = a6xx_aqe_is_enabled,
+	.restore = a6xx_gmu_restore,
 };
 
 const struct adreno_gpu_funcs a8xx_gpu_funcs = {
@@ -2981,4 +2997,5 @@ const struct adreno_gpu_funcs a8xx_gpu_funcs = {
 	.mmu_fault_handler = a8xx_fault_handler,
 	.gx_is_on = a8xx_gmu_gx_is_on,
 	.aqe_is_enabled = a6xx_aqe_is_enabled,
+	.restore = a6xx_gmu_restore,
 };
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
index 703120f49db5..5b8dd138e6da 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
@@ -109,6 +109,11 @@ struct a6xx_gpu {
 	uint64_t preempt_postamble_len;
 	bool postamble_enabled;
 
+	/* The zap shader is loaded in the secure world */
+	bool zap_loaded;
+	/* The zap shader may be gone after a hibernation restore */
+	bool zap_reload;
+
 	struct a6xx_gmu gmu;
 
 	struct drm_gem_object *shadow_bo;
diff --git a/drivers/gpu/drm/msm/adreno/adreno_device.c b/drivers/gpu/drm/msm/adreno/adreno_device.c
index eb96a2b35518..becce6f23930 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_device.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_device.c
@@ -403,8 +403,28 @@ static int adreno_system_resume(struct device *dev)
 	return pm_runtime_force_resume(dev);
 }
 
+static int adreno_system_restore(struct device *dev)
+{
+	struct msm_gpu *gpu = dev_to_gpu(dev);
+	struct adreno_gpu *adreno_gpu;
+
+	if (!gpu)
+		return 0;
+
+	adreno_gpu = to_adreno_gpu(gpu);
+	if (adreno_gpu->funcs->restore)
+		adreno_gpu->funcs->restore(adreno_gpu);
+
+	return adreno_system_resume(dev);
+}
+
 static const struct dev_pm_ops adreno_pm_ops = {
-	SYSTEM_SLEEP_PM_OPS(adreno_system_suspend, adreno_system_resume)
+	.suspend = pm_sleep_ptr(adreno_system_suspend),
+	.resume = pm_sleep_ptr(adreno_system_resume),
+	.freeze = pm_sleep_ptr(adreno_system_suspend),
+	.thaw = pm_sleep_ptr(adreno_system_resume),
+	.poweroff = pm_sleep_ptr(adreno_system_suspend),
+	.restore = pm_sleep_ptr(adreno_system_restore),
 	RUNTIME_PM_OPS(adreno_runtime_suspend, adreno_runtime_resume, NULL)
 };
 
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index 5598eb336be2..24647ed2a29e 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -81,6 +81,8 @@ struct adreno_gpu_funcs {
 	int (*mmu_fault_handler)(void *arg, unsigned long iova, int flags, void *data);
 	bool (*gx_is_on)(struct adreno_gpu *adreno_gpu);
 	bool (*aqe_is_enabled)(struct adreno_gpu *adreno_gpu);
+	/* Called on restore from hibernation, the hardware may have lost its state */
+	void (*restore)(struct adreno_gpu *adreno_gpu);
 };
 
 struct adreno_reglist {

-- 
2.54.0

