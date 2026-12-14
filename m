Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242787;
	b=XkRfd3MWP0rOrcu3ZjGa0RaL01y1KoaOs7xHsxZP8hqhmg+LLh6qRqnfQrFkrzk3jzH/
	 2SLNUY2YI83poryVBGBZml7Bh6ddhJ5D9Vn+s4CHv4lcfDrJV2fuLm1LOTua1mVz1hzVU
	 R+2F8spyqslD2OV0MXkdUAD3QRTUGz7gvAJuoFpBBLaD2ceyopj81m6NZQyfVe4fmnFDf
	 y4xLDFexrwAcscIDXV675h9iHNiWRgDThf6HkVdQQPhYZJF0KuGV18j+aWCUW5ykskNbK
	 BXlAG3zPpoXYGTTusPs5fya3EMMqI7mTzvWehvxgU0/yCoVwQ8ZHi57fOjEeZPO08Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242787;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wqCI1MM2/NuCcws3DoE7ZJ6PYD7HZVlusvMXWZfYSfY=;
	b=qMinu6ipTDbdQ9OpxsWIs3AItNRRTP0oGsCceVgI1V+iiqFJnByZ3ySwK2WEoaOMWIHy
	 xUUhrToyPyNeeL4tCjvPbnIVLXh2sgS45hYA09ESa8cy6W1oF9l3/mW6nb6BKLFiJ1MJr
	 6hqQDhisVtE2/U5WS5AuZvaA6blWOKjAW1z19PRTNIzOk6hv/GCWFZE/oTCIAMeNvpXQF
	 JLu/LJsXg5bBZF/jrOzsTOxQiWMFE7L8SeoRb1DdCQ3kOCkhu0/VMAVyZIUTypdMof64j
	 FO+7163NjTdesiFnOxhwvkP9XsNTGwS5LC+ASYo9JhqhZnttEkt/zggZ+hcIf8BckAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XCfL1Zzy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YU2fKLD2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB4E606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EB4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XCfL1Zzy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YU2fKLD2
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8BdQC1569233
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:06:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wqCI1MM2/NuCcws3DoE7ZJ6PYD7HZVlusvMXWZfYSfY=; b=XCfL1Zzywxs5slhb
	04U+86V62zUxiDfa4wMEatYAujDwWNgcgiO+SQKW270SnUyqvMmYLPcIBjyWy+47
	CxpAXc3CJTksgKpINjupqGpuVTi8WeYRTmGJbp91/UHt/WN86cfCOF0wdzDWRReg
	ta7xkyFNzV254WWOqLriO+b9pnPdO4pEWAS/rHLRtiB4WcLWED1Y39UwNUzSqGrm
	aUsOTM818kM1q8L1+LPhlL/8Z9FJWhPBDbSrlw8OlxFqFrb2PAadH+QQO5P9fqKs
	EieC9efk8/FRwGf/di3k7AtAhd2h9J5+H56GS5lNWXTSV2DQ9xDjymY6qfNMic7U
	k3w2YA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0f7m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:06:25 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso1970256b3a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242785; x=1797847585; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wqCI1MM2/NuCcws3DoE7ZJ6PYD7HZVlusvMXWZfYSfY=;
        b=YU2fKLD2hUbJGHdS0ico/fZliMYoTdsZH9nc6oj9BY06Ia1fdf2Q/smZNUjyOFG5dC
         qPmOfIIoxh3zk3ZIdRfSes/V+ZfxGpdyKMjr50DPCTtQVwwSw5OOcjmldotBWPZAMMx6
         KHIOGveQ6c6bbry/fyhp7Trg35hFDg+HljJ/uAzVxfClktak9EVVDVe4iML3dtoXUmi5
         a5Tfv2CCWoXguFFMH7yBeoDnzuHkcFB4IQeROkNZCXhg/hPduAxp7lRKCUjltvx1vOZ+
         tI1+6kAnC5T8amrSZ5MtC4GmuF4X61Fu6iQ8T1Wdlo0lyClzXDdHnd2H402xqKWeOl85
         9UHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242785; x=1797847585;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wqCI1MM2/NuCcws3DoE7ZJ6PYD7HZVlusvMXWZfYSfY=;
        b=xCKa0MPWo6SCjiCznSDPiTExZwc5tmp4sdkJod2UfJJ/u77C112ofwd2mnH2avOCwR
         4+V/w1t+Y4KQyC5Bv8EPXSUkxm2hOMjGm8iKD7GUSsaWTHbKhWvtYf2yLyw+iXiuJ1io
         whgHYHXLU3Jp3YRBsCi0bs/MSdRctWnVSsqQb8W/5W70t9kQRJFvQpAoL/9EC+5NtHFU
         FS0UlGNJf5BRv/QNRm6EtjHW6ET3xcYiMq5jEaRnNl5Ug6q7iwNVGbrc53x17tYE0Xzy
         ZMlzQHOCCwxgS9SzKG6WxPst5RsNkpLHW47nebGfz2sPRwKGDJ7JHUzALmHHdxVH9Vz7
         7Mfw==
X-Forwarded-Encrypted: i=1; AL+hErH5zD/ak596uwS+hzi9qtn05OFvCfz/NnxvRlYIGH3lB+/KOrl5sAvmHZMgiFrXgd+bzx0sAVpNvxWAe5Ge@vger.kernel.org
X-Gm-Message-State: AB4q+uH8l4dTjIHuxWy/bQ0IgksdgzvOcsfpZB6ILJ/7qk0YBX4qE3Da
	cMboqeCIapBl3jshySCtZilQpwz8rFV54cZwyamVf4rIAqUzfAwBnIagDFfaxStauw42WRvJm8S
	F+Ur8iUTQYp65vZez0b6N1q5CczbChaPqyHGJZ7HNSe4pZIVbQVkfUc2zdARLtq0AfOZm
X-Gm-Gg: AZFdTZdsKIFrFIVmMbbYBvzbXZhUr4piiA+vkqRqcwgQONNqTK8esOqf0scqC3jaKbQ
	Gk+Pc6xvhOSO4RSbA2cYo9EEdv4S4WAUmaFC1OLWTgt37m5V7hSb6LPCt1GtwZPLgEim1RCQMfL
	VIsSXdk4YRiE7v0zC5kKzK5f0gX/DmBYdzdFYoWujqVyHVUFgtB3ppY7iY3SNQKf53tB2qRge3R
	e697P7yKNSTCk8XjerMe8gG6U7PY1xIshPNcDVBmWzRoQIiSugkSjHF81RA8+SdxvUU/GdT6Rsm
	DZ/GolxlpLa6vWrBcNvHcmDiI4wYxHFcUybKcoS/3Htx22WTgSIx7tG8LUWLRKXHZaLyyC9hL5O
	imZw+K+Vd3t/QG4zGbKQalInOBW8C6g9LYEISTFV4JQieyiKB+rS+6rKcbDO0lchMfTd88rLBM/
	VSCHlREAhNRoJg6g==
X-Received: by 2002:a05:6a00:4189:b0:8e3:8263:7ccd with SMTP id d2e1a72fcca58-8e983577292mr4818304b3a.15.1797242784961;
        Mon, 14 Dec 2026 02:06:24 -0800 (PST)
X-Received: by 2002:a05:6a00:4189:b0:8e3:8263:7ccd with SMTP id d2e1a72fcca58-8e983577292mr4818278b3a.15.1797242784432;
        Mon, 14 Dec 2026 02:06:24 -0800 (PST)
Received: from [10.92.162.102] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4535d066sm3154691b3a.37.2026.12.14.02.06.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:06:24 -0800 (PST)
Message-ID: <43b6eb8a-e447-471a-b304-f7052980d619@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:36:17 +0530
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
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto
 engine for SDHC
To: Shigeaki Asai <asai.6265@gmail.com>
Cc: andersson@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
        konrad.dybcio@oss.qualcomm.com, konradybcio@kernel.org,
        krzk+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, neeraj.soni@oss.qualcomm.com,
        robh@kernel.org, sophon@radxa.com
References: <ba395834-0bb2-4aee-bb5e-e3616747057a@oss.qualcomm.com>
 <20261213143318.2359117-1-asai.6265@gmail.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261213143318.2359117-1-asai.6265@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 9qHBdL55HCd0nPBEY1WQxqD7x9ZjU_EJ
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fbfa1 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ksxQWNrZAAAA:8 a=tBmmHzOCrU1KnCi9TDwA:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-ORIG-GUID: 9qHBdL55HCd0nPBEY1WQxqD7x9ZjU_EJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfX9PqXocVByL6O
 y8fzW/rQGcPJSXRaaHDPPokJbqJ4REno8HIQIjWRj4RNLpjUgHIFVMfXch8pr6gbNwBt1DTbmGv
 aaVbLyQvs4rNgq4gurQx2ywxMhEcdjOJ7szQQWl3t9UskyG9MGg0Un1bnhmDrGaPZGIfqmUxKBB
 hRcSbzkT3xXiJ25p5fMGiOWyGzyuFA2kMptMvSyiFIus70JF7BA+3kpST0ynm3PBk1DRJ+LoIsa
 rD8Hg4NRxEI2ZPNsM9sYDmcCaNFgZ6FEEMB30RUFcGomeo/WgBTEz1i3NvnzWKa2qqydfsn1Tbv
 o8PMchkJeOMe5HkhYs6v/JtmZd5S1pErqUWchMIyQ0jpch2R9EC/NtvNoRV2ogbyY/goieq7xgL
 XX4hdQ9iXaTvqY7lrzgjas2UIvdfwKVwpcIBLA3aPxO6Q5ayi+bN7tXOdQQhP81nk6aRjPF6mDY
 rQb1FmDfwjcWmZEwMlg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfX12A/2lBr5nuY
 brLpBRMcjT/pgs2MU2eXQfcSixKSW2ieZCdOWRf9Y8NbnI/0zu8heomP7q3i2Y6vKU+s9zabDNq
 GNQw/EDEPZ6hMIsxZfu0BUxYSHlNPjI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140040

On 13-12-2026 20:03, Shigeaki Asai wrote:
> On 13-12-2026 12:05, Kuldeep Singh wrote:
>> Can you try with this series applied too for sdhc-ice?
>> https://lore.kernel.org/linux-arm-msm/20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com/
>>
>> If still issue persists, kindly share the logs so that I can check more.
> 
> I tested the v13 patches 1/6 to 4/6 (5/6 is for the monaco, 6/6 is for the lemans; neither applies to this SoC) on Q6A - BOOT.MXF.1.0.1-00549-KODIAKWP-1, but problem still occurred.
> I have not tested it on Radxa's newer firmware, 260916.
> 
> The following is log
> 
> [    0.000000] Kernel command line: boot=UUID=1312-3204 disk=UUID=9e406edf-42b3-4bd9-a7bd-7e6831abbf6c quiet earlycon console=ttyMSM0,115200n8 console=tty0 coherent_pool=2M irqchip.gicv3_pseudo_nmi=0 systemd.debug_shell=ttyMSM0 ignore_loglevel initcall_debug keep_bootcon
> ...
> [    9.330260] calling  qcom_ice_driver_init+0x0/0x2c @ 1
> [    9.335555] probe of 7c8000.crypto with driver qcom-ice returned -517 after 2 usecs
> [    9.343442] initcall qcom_ice_driver_init+0x0/0x2c returned 0 after 7895 usecs
> ...
> [   14.070549] calling  sdhci_msm_driver_init+0x0/0x28 @ 1
> [   14.075948] probe of 7c4000.mmc with driver sdhci_msm returned -517 after 11 usecs
> [   14.075983] initcall sdhci_msm_driver_init+0x0/0x28 returned 0 after 66 usecs
> [   14.076079] probe of 8804000.mmc with driver sdhci_msm returned -517 after 9 usecs
> ...
> [   17.331007] qcom-ice 7c8000.crypto: Found QC Inline Crypto Engine (ICE) v3.2.0
> [   17.346200] qcom-ice 7c8000.crypto: QC Hardware Key Manager (HWKM) version v1
> [   17.353616] qcom-ice 7c8000.crypto: A supported HWKM is not present. Supporting raw keys only.
> [   17.362538] probe of 7c8000.crypto with driver qcom-ice returned 0 after 31729 usecs
> ...
> [   17.694968] probe of 8804000.mmc with driver sdhci_msm returned -517 after 4 usecs
> [   17.695028] probe of 7c4000.mmc with driver sdhci_msm returned -517 after 4 usecs
> ...
> [   25.924313] hub 2-0:1.0: 1 port detected
> [   25.932448] probe of 2-0:1.0 with driver hub returned 0 after 15877 usecs
> [   25.946448] probe of usb2 with driver usb returned 0 after 29902 usecs
> [   25.959927] usb usb3: We don't know the algorithms for LPM for this host, disabling LPM.
> [   25.977533] hub 3-0:1.0: USB hub found
> [   25.985287] hub 3-0:1.0: 1 port detected
> [   25.993410] probe of 3-0:1.0 with driver hub returned 0 after 15880 usecs
> [   26.007594] probe of usb3 with driver usb returned 0 after 30119 usecs
> [   26.021073] probe of xhci-hcd.2.auto with driver xhci-hcd returned 0 after 206146 usecs
> [   26.037554] usb 1-1: new high-speed USB device number 2 using xhci-hcd
> [   26.038773] probe of a600000.usb with driver dwc3-qcom returned 0 after 230402 usecs
> [   26.067881] probe of 18591000.cpufreq with driver qcom-cpufreq-hw returned 517 af
> ##### Here is reset
> --- next boot (XBL) ---
> B -    299784 - PMIC A:2.0 B:1.0 C:2.2 I:1.0
> B -    301584 - PM: Reset by PSHOLD
> B -    303932 - PM: Reset Type: Warm Reset
> B -    307257 - PM: Warm reset count:0x1
Seems ice driver initially deferred due to qcom_scm isn't available and
later probed successfully and sdhci-msm try to get ice handle but seems
unable to get and device reset could be due to noc error in QTEE which
might be causing this issue. NOC error details are usually captured in
TZ logs.

https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tree/drivers/soc/qcom/ice.c#n569

Do we have complete kernel serial logs? Not sure why qcom_scm didn't
probe on time as it should be quickest to do so.

Also, looking at device environment you shared initially,
https://lore.kernel.org/all/20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com/

Seems only UFS storage is being enabled(in DT) and not MMC and hence,
UFS-ICE will be applicable. But then i see sdhci-msm probe too whereas
there's no DT added for MMC in the shared link.
Can you please clarify more on setup you are working? Does it have both
the storages? If so, which one is boot media?

Please note, ICE works for the storage which is selected as boot media
and not for the secondary storage with QTEE. If UFS is boot media, then
MMC_CRYPTO should be off.

-- 
Regards
Kuldeep

