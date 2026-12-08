Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710763;
	b=BnnEXPJf4m4n6HD1/J2SIeqyKS2krNFpLTF44kr+WDH2AQt62JMVLZkUu43HRjjx4y4n
	 hHI9YVZqUbamzIaMBMrxrOUmW8bE/yy80d4mhX68FPEyTFXmNsXbBVio+UwlVuCkURla3
	 skqRlswZfCXyV2TLxvF2V2RcQ2M6prUTjVb3gfm91uD0oxqTCw3bHcqWlGNnGtelAemX2
	 0CgHmlLkV5X6kw1dh5QSEXMzcNXJTNtCLFUiqa0Ig+aiMm+qNZBxRByvZM9mVaDTcyK8w
	 EwZbZDMq8QRwDMYTtvv3iK/c+7OpRZHfOdDJKGKjBv0t8dZDjSC8U0s+Z9m7hCPyKPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yoqquPKgowVcyl+03nAX++izanVlr45E+HLLmaqni6w=;
	b=TyLRQXnSBPjx92VF2DHi7XMu+ZIja86OTHUHzqJ5Q2VuvPHaym8VHdpuGsQnrABNNhEn
	 P5E5+kr4Gi/T7jmq/XM2M+KLiSEl130NcMjF8Pt8Ju+EhTN3LygRdH+fACNlrglKUZywG
	 2CABBqvIzkGhmKBeNbMBwDLhITRHjX6lIA2NZeY6RV64mpRr3g7ilfIjAYObMT1btoNAM
	 ZdBhhfaL44olHLS6dGsdOLymlcZEdJPbrX4tKTKluk3x4WBgBfH2Ysl9+2lPXVH26a0pf
	 qlKPkLSdz6X9f4iGJ+varuHSoUEi+XpEu4dFOMI4M0Q66o1sjfrriWrhTUmmdJCLdtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W7GxbrCA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1NLCwTd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AE5606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 06:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6AE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W7GxbrCA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1NLCwTd
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDQcw864277
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 06:19:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yoqquPKgowVcyl+03nAX++izanVlr45E+HLLmaqni6w=; b=W7GxbrCAajqPuhtu
	r03SWR4z1xKrQqtXKdUHjUfA/TS/tH3q6tOX7v1kVpFCYj72DEo9/0y6hsLg47RE
	KzfI1wx70ccVq7dpb4cLhUUXloghJco4lpsRv52kpFu7lIEp8J0qDAE2kcCsDlTt
	/sTy9Zf7GDyfy1+vEXcTWrbQ8x04BSgRpaNnkGuBqyK/BPPDuL4QWAp7Mala/iA3
	nhb61xjgx5tQHpBWaMKAarOy+FSLf+UQVXHGi4mwdvbsGK+X9F/D172tyjWphmYd
	yFrN6NLmsSKCuRNX4ByhnP7uvtx5c0t7FACLI0iuIxJPEMsBwxC6bd8mDep0JjPW
	sd9X4w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0ec0h7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 06:19:21 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f05c68629cso40100035ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 22:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796710761; x=1797315561; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yoqquPKgowVcyl+03nAX++izanVlr45E+HLLmaqni6w=;
        b=R1NLCwTdF7/1y2F43oFbOWOaJqXI0+7mM1mVSUsM1Q0/buPCL1iZq273/dey+Bn/B5
         QEOwcEcnwbpAuX91H+SmPLCH65nv0n9Wzgx6ixiHCyZJ66YGwc6nYXKD/IrEy5UA344p
         3Zi462EuaHnjpeb3aaXgd2ukgu0fRK1cVWFVuuTmg42Q6MzRTTdSzxnwLEqBn2FpM+p9
         KoTpWXpFs0rfQP+S9TtOiqDzBRusIvozT5IqaFOiWOb+90nWTI0Ch8/ouGIkOYlUVl7I
         0TDBG61kidq8V9b3qqWphggsHymlMdsfdAH9wimTg6M8Kw4HHJ0SEyQwPTSY88j2Svdt
         J+aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710761; x=1797315561;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yoqquPKgowVcyl+03nAX++izanVlr45E+HLLmaqni6w=;
        b=jrRsqmWuCSQlkgDxRXOWP6NRXLkUlZC/kBn84LHoGT+w34nv/zwwtpHx8tP6oXDTpF
         2uuByXdq6RPdQE+nk3u2dft230w+K/oVm9HTUTDFLndWEJiWvgsPtkkx5CnYaNn9UBnM
         e9Z9XzjWHudLkpSukbXt1NTyEUtPi38fMez/saQ2WFwcOLx0p5ZuefbD99Ve/U9U1LSH
         QI0swz2yuErDLNha2BNyGsuzmVvC6XQZpiUlRNiyjW9zSv2fbAeSik8SpkHNFmMBCq3a
         ZTmueuy6gXWnoabqppS9a7eIdjwSijwCQW090ICQRSlCCxse7fn5yZbSdiSrTzp53+CE
         LlsA==
X-Gm-Message-State: AB4q+uGp3Cf8WjbHrjzH3GevapXxUx2+99A5Jn9C16DJeJeeMIPhYTRD
	SmIpd/7LCzlAM51IY7J0pgdAQwdkyBVx3x6XsHWV8Lkcvzod0oa2KsI88SfuIjy4iPt+XeskaYz
	Z80tu2uf7hQBhbCmhRZHSiT3J7WQofNm4nJFf8eBvrC63991FkOG6BQMfSYSLGme26bh8
X-Gm-Gg: AZFdTZcgmjb7ONgueOpsnIs6gx60bD70R48uQT0xuHS0ESbI57v1jQg6v7HIxTICn8Q
	7eZbQk3wBxXISpPpVgxv23i+9oKSZsOrygMWKghjQAWbn4T20M+CLRUN5SbPW+ZuXB5dIDuIV8T
	E1WM+ocEEa82JLARUQC2Fb/C4Solp8QLOBnE0HgjUCzgmMmG1dwK7rLrO5rGwykwTrZQbRnzjn6
	YevrIYJrA9dPbKsMOH90PGZlI3p4qhhBqdEWhOWSlW504YeF8MXJ32pDBk2YJucn/lBsLdSapa6
	Ackf6kUe1JwiLhh9b5Bb1OsdIeN1DMkTua93ZDUhOh43JH0Ln8j/VcB9YNRyjvFZC9+g0HrZJ2u
	JJ0+fNKHefIimlZJdTA0akRXRf/sjZoq0VJSM0E2u4q7Cp7edNLdCmfIbhf8TuWTQrqEtpjVm7s
	ku
X-Received: by 2002:a17:902:e802:b0:2e2:c8a1:ab63 with SMTP id d9443c01a7336-2f1ba1434ebmr135385515ad.17.1796710760626;
        Mon, 07 Dec 2026 22:19:20 -0800 (PST)
X-Received: by 2002:a17:902:e802:b0:2e2:c8a1:ab63 with SMTP id d9443c01a7336-2f1ba1434ebmr135385145ad.17.1796710760080;
        Mon, 07 Dec 2026 22:19:20 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ec40sm62557405ad.72.2026.12.07.22.19.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 22:19:19 -0800 (PST)
Message-ID: <a3fe504a-3bbe-4986-9ef4-ef3dfe13d72c@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 11:49:13 +0530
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
Subject: Re: [PATCH v6 00/11] phy: qualcomm: qmp-combo: update DP PHY PLL
 programming on Glymur
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa
 <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
References: <20261028-glymur-phy-v3-v6-0-1f1d2e565a66@oss.qualcomm.com>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <20261028-glymur-phy-v3-v6-0-1f1d2e565a66@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: jXAWg8i2DUPQNkK2KbdfvAmUgrBvXBS0
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b17a169 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=-GvMLN3zA1N-L3DCle8A:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=zY0JdQc1-4EAyPf5TuXT:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMyBTYWx0ZWRfX0c6eWBwGRpfO
 NNaZ3eQDNaa94xX2hzZLUSiQsD/4cSSVBjkwx/YdeBaw+M8lKFXpOFFy6gGRSh2PqmCbdhj9Znm
 tRInsfnA2b7xvYtKY7nrbElTarV5Y2i2qu3roqj4GpM1h4uM5qUY1t+D2N1/LGm0juLnnlaOFVo
 +xbUQAMHjKq3kV3HqegfyBOv9AENBwzIyASHgmIykIDgiLxOafX2eG5QHc7vK1pyaFD4SPW9cqi
 VT3OgNt3VpNuRv+yEYxWRyDBgdVIIcdGOW6TOoE3wq9N3jgKG8pQ08F4T6MxL4vQUDv9yaiIq0Q
 54XhlMJwnrIDz7ee8ci+cUMo7YgTY66h+Ombr02/8RHxJMdz41DINNNBacC1zmWXc0mcGEBmyWX
 mR3BDsKncYb0/6W8eLklFjrnArDVHIUFjMpJ27dHIe++uxN6pfRKTNzRDOhWQrayS1XuEV5AShh
 9GVITaXGoAQBGCw69OA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMyBTYWx0ZWRfX9Ij9jxj8n/1h
 z58g+krfiyNHc/4YrA+kWO56RZzE6JTKVaoNJynrI9nBAjApy0hFhqAU8jpgDzAoj9YXeHKTb/O
 vV2NhtYH1Ckj71Uzj2ait299Bbyywfw=
X-Proofpoint-GUID: jXAWg8i2DUPQNkK2KbdfvAmUgrBvXBS0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080023


On 10/28/2026 4:07 PM, Nabige Aala wrote:
> The existing DP PHY PLL and AUX configuration for the Glymur platform
> does not fully follow the Hardware Programming Guide requirements for
> DP over Type-C, which results in DP link bring-up failures.
>
> [   38.158644] [drm:msm_dp_ctrl_link_train_1_2 [msm]] *ERROR* link
> training #2 on phy 1 failed. ret=-110
> [   38.160656] [drm:msm_dp_ctrl_setup_main_link [msm]] *ERROR* link
> training of LTTPR(s) failed. ret=-110
> [   38.167330] [drm:msm_dp_aux_isr [msm]] *ERROR* Unexpected DP AUX IRQ
> 0x01000000 when not busy
>
> Update the DP PHY programming sequence and PLL-related register
> settings to align with the latest HPG recommendations. With this
> change, DP link training completes successfully on Glymur-based
> platforms.
>
> Fixes: d10736db98d2 ("phy: qualcomm: qmp-combo: Add DP offsets and
> settings for Glymur platforms")
> Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
>
> Changes in v5:
> - split two patches into more logical chunks.(Mani)
> - Add proper Fixes and improve the commit message with rational for
>    the change.(Mani)
> - Fix the 2-lane DP that was broken in v4.(Oleg)
> - Link to v4:
>    https://lore.kernel.org/all/20260908-glymur-phy-v3-v4-0-ff22e5150538@oss.qualcomm.com/
>
> Changes in v2:
> - Use the DP-specific v8 COM status register definitions
>    (DP_QSERDES_V8_COM_C_READY_STATUS and DP_QSERDES_V8_COM_CMN_STATUS)
>    instead of adding new N3 USB/DP variants.(Konrad)
> - Drop the qmp_v8_combo_configure_dp_mode() implementation and
>    reuse the common qmp_combo_configure_dp_mode() helper, restoring
>    orientation-specific DP_PHY_MODE programming (0x4c/0x5c) and addressing
>    review comments regarding DP_PHY_MODE handling.
> - Include phy-qcom-qmp-dp-qserdes-com-v8.h for the DP COM register
>    definitions.
> - Update patch author to Ritesh Kumar.(Konrad)
> - Link to v1:
>    https://lore.kernel.org/all/20260419-glymur_dp-v1-1-ad1067a8e8ae@oss.qualcomm.com/
>
> Changes in v3:
> - Split the monolithic patch into a logical 4-patch series (Dmitry):
>    - Patch 1: Add DP COM v8 header and fix register layout
>    - Patch 2: Update DP PHY common init tables
>    - Patch 3: Update link rate specific DP PHY tables
>    - Patch 4: Rework DP PHY runtime configuration
> - Improved commit messages with detailed explanations for each change
> - Better separation of concerns: header additions, table updates, and
>    runtime logic changes are now in separate patches for easier review
> - Link to v2:
>    https://lore.kernel.org/all/20260721-glymur-phy-conf-v1-1-7c8909552c5e@oss.qualcomm.com/
>
> Changes in v4:
> - Split patch 4 ("Rework DP PHY runtime configuration") into 4 separate
>    patches to address review feedback (Mani)
> - Add named constants QSERDES_DP_PHY_CFG1_V456 (0x0f) and
>    QSERDES_DP_PHY_CFG1_V8 (0x2f) for the DP_PHY_CFG_1 magic values;
>    use them via a new dp_phy_cfg1 field in qmp_phy_cfg (Mani)
> - Set QSERDES_DP_PHY_CFG_1 to 0x2f on Glymur instead of 0x0f (Konrad)
> - Update qmp_combo_configure_dp_mode() to ignore TypeC reverse state
>    on Glymur via a new dp_mode_ignore_reverse flag in qmp_phy_cfg (Konrad)
> - Fix ignored return value of cfg->configure_dp_phy() in
>    qmp_combo_dp_power_on() (Konrad)
> - Make AUXLESS_SETUP_CYC, AUXLESS_SILENCE_CYC and LFPS_PERIOD writes
>    in qmp_v8_configure_dp_clocks() rate-dependent (Konrad)
> - Remove duplicated LFPS_PERIOD write in qmp_v8_configure_dp_clocks()
>    (Konrad)
> - Make LN0/LN1_DRV_LVL writes swing/pre-emphasis level dependent via
>    new qmp_dp_v8_ln_drv_lvl_hbr_rbr and qmp_dp_v8_ln_drv_lvl_hbr3_hbr2
>    tables
> - Make 2-lane drvr0_en/drvr1_en values in qmp_v8_configure_dp_phy()
>    depend on the reverse state (Konrad)
> - Patches 1-3 are unchanged from v3
> - Link to v3:
>    https://patch.msgid.link/20260828-glymur-phy-v3-v3-0-8e73ce7c4636@oss.qualcomm.com
>
> Changes in v5:
> - split two patches into more logical chunks.(Mani)
> - Add proper Fixes and improve the commit message with rational for
>    the change.(Mani)
> - Fix the 2-lane DP that was broken in v4.(Oleg)
> - Link to v4:
>    https://lore.kernel.org/all/20260908-glymur-phy-v3-v4-0-ff22e5150538@oss.qualcomm.com/
>
> Changes in v6:
> - Drop inline unncessary comments (konrad)
> - Fix QSERDES_V8_LALB_CLKBUF_ENABLE value for dp_tx lane from 0x87 to
>    0x8f in qmp_v8_configure_dp_phy(). (Konrad)
> - Simplify qmp_v8_configure_dp_phy() poll sequence: drop the redundant
>    intermediate error check and the second readl_poll_timeout() on
>    QPHY_COM_CMN_STATUS; return the single poll result directly. (konrad)
> - Replace mutex_lock/unlock pair in qmp_combo_dp_power_on() with
>    guard(mutex) and drop the goto out_unlock label; use early return on
>    configure_dp_phy() failure instead. (Konrad)
> - Link to v5: https://lore.kernel.org/all/20261001-glymur-phy-v3-v5-0-3848c2615d5a@oss.qualcomm.com/
>
> ---
> Nabige Aala (1):
>        phy: qualcomm: qmp-combo: Fix error propagation in qmp_combo_dp_power_on()
>
> Ritesh Kumar (10):
>        phy: qualcomm: qmp-combo: Add DP COM v8 header and fix register layout
>        phy: qualcomm: qmp-combo: Update DP PHY common init tables
>        phy: qualcomm: qmp-combo: Update link rate specific DP PHY tables
>        phy: qualcomm: qmp-combo: Ignore Type-C orientation for Glymur DP mode
>        phy: qualcomm: qmp-combo: Add hardware-specific dp_aux_cfg2 and dp_phy_cfg1 fields
>        phy: qualcomm: qmp-combo: Add v8 PCS-level drive level tables for Glymur
>        phy: qualcomm: qmp-combo: Extract common DP PHY init sequence
>        phy: qualcomm: qmp-combo: Remove VCO_DIV programming from qmp_v8_configure_dp_clocks()
>        phy: qualcomm: qmp-combo: Add per-link-rate auxless/LFPS and drive level for Glymur
>        phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY init and configure sequences
>
>   drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 352 ++++++++++++++++++++----------
>   1 file changed, 241 insertions(+), 111 deletions(-)
> ---
> base-commit: 20a33c6b6cbe7e4805dfb6cd68816937443aa148
> change-id: 20260824-glymur-phy-v3-b67c4702dfb2

Hi,
This is gentle follow up of this series.
I wanted to check whether there has been a chance to review the series 
or if there are any concerns that I should address. Any feedback would 
be greatly appreciated.

Thank you for your time and consideration.

Regards,

Nabige Aala

> Best regards,
> --
> Nabige Aala <nabige.aala@oss.qualcomm.com>
