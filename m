Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347987;
	b=q1NW28A3T+HUSTVBhIHYELjRqxAJFJA/DVZXiCtdfeLFIMD3/h4p1Ooxcc8U5CZ1Lsvl
	 OQOq1t20FigFl+ytgdFees/wi7xSE9Lo3HeMxeFY0QBOlIAkuWRatxWfGqFrKjix7Fkz/
	 LwzGxWXkzWiWlOxbAvn0Y5jlROb4hAv6+ie1XLcQ2oYRzIsvKbu1cvg0U1fwoN+N69ttX
	 9JekQYr4QqJrhH8lRdk32RK0zSUr3+SclR49rOpZsEDh4LUvAyYXXkmxtuns71lhYdfEt
	 2F6p4lOTHIH89UFBivmjPX7xjU+zHazpVlSIelScfxgvmlREYBbCqeA1JgOqozPgwSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jECvWgn1nIxw83dMP8qWK6nUkzk0rt1vBLMxpOvCgSc=;
	b=IUUQVN6CM7MWxvEAD+7OecvBtU9Wz3wNK5dm0eEYnBHgRqM8QIeNrwbpEA+FWa4byTLZ
	 TmxD7canOnA00TyE1SMRStZ/AHYZWKjRzgYg6CU7cTXpVKEYIamydlbSwMuYsBNyyNgfl
	 rqrVuqCovwXn6DWyRK4vKc4mbtwcaTtDuixlyrgJPNuOEvHmqSH7Kg2DaKtlOLNWFcbpQ
	 And4T47ushui0zAz3PoNPfM/7FSPSfvCE7qzJiIx6FZfJ83uf8zDJ+/t/NkHV3Gg4W7DW
	 s8PGqt+MeNFasZBHlJwOZ7H9YTiKXxBqXVL3XPxnF4jXiiONcb/antdEGSfXGVpv2lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AUlteEN3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f3V8XGmG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFE2606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EFE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AUlteEN3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f3V8XGmG
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1tps3493832
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:19:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jECvWgn1nIxw83dMP8qWK6
	nUkzk0rt1vBLMxpOvCgSc=; b=AUlteEN3cgnvsBUYNmSBvF12rDlkBlbP+1WiXw
	zboNL32gbkRIYTD77ygs62qk/Q2zakVlg9zAH1WUVrUkBAEJMYYqHn4XpoIMtK9E
	vNNlTpsehf1Nyui6GixfVZcT8ysLjWfXjWsW5UlEKD3tChoYC5LBwOm/zMUc0VTk
	PJuw1zZa9EcviA1zfICfNzVXX+OQRM2huiXGgdgzoiB3YM97hv/Ac0MBDKR0PmGB
	huCZ3biArt7+ciggq056srnAen2vFfxHOWIpYcpsQhbZXjEONjlekw0oD+5Uwbt5
	UcUTmrzcPav0k37HDfugIVQqV1Oiqi//CMKMZjnPpzEB9NFA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjab43a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:19:45 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f03a63cf46so213479e0c.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347985; x=1797952785; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jECvWgn1nIxw83dMP8qWK6nUkzk0rt1vBLMxpOvCgSc=;
        b=f3V8XGmG3R2XQyTlTTzxjeYqq5wdUIBGvn9YHIvPWy008xU6JbhJoVkT5izB++gSiy
         AvGNlfg5Sy8lrpJx38bOz1+WvvkFS8dd7Sk2gtfoqJeM9DBLs1qzOIkgcETS8VmR9D3n
         sDDGqAWNWm/stLnI7ojJZgE1W89eXsQ+zDw51yxIf9h7pngBZM5W8dWiHsjuNi/BOUV7
         GeqV8UYTH5MYXGlWV5rNoPwotIMEZVzmlQX9Upbk1RKnyNJ7rPUuqFS+zzMsIIECQESj
         lfACkjYerk/j8uefzbuZOvdVfUyxSkiawDEwXgq7eDehwFuvg2c6SOjFRL1bOSZrheoo
         9H5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347985; x=1797952785;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jECvWgn1nIxw83dMP8qWK6nUkzk0rt1vBLMxpOvCgSc=;
        b=tNYVgD0Y5IjMo2g5zm00UjnBZhUSygP/lj0PJKOvUCCzAE3ljLIyLKHWo6PwF23lSu
         iPKlS8jtndSsRk7IKvJylBalcfo30e78PquSHOCRY84Cdfce6ur7y0ssAe5wkzzj2Kn/
         76rqIhCQJz4EulUOwu1Yg2V5nHLALwcHrsj2/iueuExEK9Pgb+jk0TduStMNMnAGDyn0
         7Z+1M/TFH6KedSPDkqz3jV0aUKFxD5xATjfj+V/xfy1Hq7a+R6KuuyDOEGZMFo2auUCE
         MJn+WEFqnKy1fd9kwOF8Zn/dn7tpDtKlX1KeBCldQtYjSGRIBpAMWNdXd98pjWGjInUQ
         DnGw==
X-Gm-Message-State: AB4q+uECqK7nA0el5c+hSCkVhth+gm+dZinsxli96JVjC/5glJKLcf7C
	bWR9ORFFoGukOh4HjVzy+Fnq93qJVjrq0M56vBJwYmgOCvwbl0P1nvEChPlPhquty9snPLuxkg2
	zwxSa1kRAT5+I6xOlJicPNniMhcxlm3KM2B/aex5vH2dokV8JzPdAftw08BS8MMlDZG1e
X-Gm-Gg: AZFdTZdwF8+OJvzqNxYFv4v+PmXwesh8qmW3aSSv4kPu8CYNVEQEBHKUiJA6UwJxkdo
	aXlMV17v8IOCOcbyI/ufNPwv4OgBcQN6Y/QN/7oUXWE1mm3oAtnBqvys4aVoS3bECfdaY0GHm2m
	DTv/wHIc/ZRu2tq2+ZBXivUD1f8HIRG5gGbubecwKwdVjNKjY4WucxS70h7pyv/M76KaMs0J7ho
	oAuN3Xr/pDC32lMzGm8Wi+dhVKF72MPtvrpQSJqYNAlXY2Ycb0k9HWvgCibIv6WgM1X2TmLzAIB
	anYTLzTZSwfuIxDLvjsUTcb6Ojp3oEcFxkZO7HVLX6MtoYkh5+Gma9d0reEkwtFik1gN5v9BQ0I
	0OkCUI+duqzBXmgsDNCzDDfGcnWoXsfwoxRlLp/m0dl0R620R3I0X8uaKYEiP2zTHwzuaGP/icV
	fMjBYpZDOGbUv+spFYuMErNLCdRsA0nWcNQvcCRYmQl/nPnO+uzfJx6Gwj7bmPxQXlvFOlT9RZD
	g==
X-Received: by 2002:a05:6122:4895:b0:5f0:1113:fa02 with SMTP id 71dfb90a1353d-5f180241c92mr4895523e0c.23.1797347984650;
        Tue, 15 Dec 2026 07:19:44 -0800 (PST)
X-Received: by 2002:a05:6122:4895:b0:5f0:1113:fa02 with SMTP id 71dfb90a1353d-5f180241c92mr4895497e0c.23.1797347984243;
        Tue, 15 Dec 2026 07:19:44 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f592bsm3992759f8f.25.2026.12.15.07.19.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:19:43 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:19:41 +0100
Subject: [PATCH] dt-bindings: mfd: qcom,tcsr: document the Seca TCSR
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
Message-Id: <20261215-seca-tcsr-v1-1-80a26802d220@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAIxaIWsC/2WNQQ6CMBBFr9J07ZAWAYEY4z0Mi1IHbWKLdAohI
 d7dAu7cTPJ+/ry/cEJvkHjNFu5xMmR6F0EeGNdP5R4I5h6ZpyItZCpzINQKgiYPmaiqmGHXFiW
 P/bfHzsyb69bs7HEYozLsIW8VIejeWhNq5nAO8NNm679FIrUN1uz8v6c1RD04ZREmCQJUKkWBu
 eyOp/LaEyXDqF6rPYnnwpvP5wvRSdHu3gAAAA==
X-Change-ID: 20261215-seca-tcsr-4099612efb68
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1427;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=vWPe6GgNxVDcOh1g1zdoVhPTyM9YawhPjslUfbldwJ4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIVqO+4mkjSr/Yl41j/IDotYfHZKUSQDDdh0ii
 8lg5OORRm6JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayFajgAKCRAFnS7L/zaE
 wyvED/0TyFDWYQ2nAwdsHIOtnsqN8d+6xcyXtqHLree10AZ84YgxBPeq0LgB+Gkiyn805hqnH7H
 EU2A7ID+/rPc7xS0Lf2FZ9COn2tsrCmPWcMt//DGLGKcVPycJupPJBgUrRxQ80wFHKxK+DUBWu2
 SWpwmVgx+s2RvVZ8rEwpacYpCgrU0bpfVAqVKNU3FSUiTnGvL5LwPHxPIKXKfJReK/pGqK93mxo
 8ZCh0Az+apsAqd9UsNfM3xw9wh89hQPcsH6E/odmVVbVCSOVqpAlOAHIDM+iThagdM+uJJDAK0/
 /O9DgpejxAltDvX/WK9Jg89BkhNcqwvWxCKHKp1hoi9Hh2mnogeKiEYtQLWInO2avK22mZ5iPS4
 tfEY85wYvLfyCMOCrM2oxb1l93pi7BNWdGiyYirTVaY9vy7pb4lOfBTkdN0fnbduQLcj/EfQPml
 wYa3h5GQGBp9Wsfa18yidB445VOn5AIr3wxrdJPdxF8qm+1I0SP+F3jONaQ9Jfi2e3UstMRLUVG
 bfj7PRVsYsPKBVSdYP7b/URMJ4NjLJyflDAZvC8V500SBqVNLwQ04d6S2AYGCDMWKMhXIqNRRJ9
 QfEq1RhUqUbh5FXUwrqSV5P6gUHMPG1P2WCnz1LXwnuRYT0GkAgDFBbydrPwXU41rMmCtAL468o
 fYCltpL1iRVJtlA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX3l6x2ueeEHZk
 kJ72pQrtYS9++ygs6ZtCxz2EZJQgBV3JZOnmSbC5F18M2nlzoHQIUBxHhKHKs3xPYfxOCDbKw2W
 cqLPC6RZ9ONwEl6yq+mqbx7wFLu2lfU=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b215a91 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YfGN1eLOjXHYBZ4ghuwA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: zzksHB7RaGMYsm2y4_nifkAiN4wzk8OX
X-Proofpoint-GUID: zzksHB7RaGMYsm2y4_nifkAiN4wzk8OX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXyj2ImPOWcGp8
 2ezLuftMmUBhIP39sUjHD8VCa+4evrP9hib0p32fkthcBxoU+igrNgzv994SPs/QlmWmkACPMB5
 JF5ZvMw6WIIfLahrG6IOTqIzaOmTHw+7XLkHoyt+xoKJXMqQ39vSKASCz8qhu/q4R4MCbr2Srr8
 nmCxCtS6w6DnCHuuk4ltdfJtgvzzas2Q8av6qbS+ty7inzji0R8OxYRkmUgIXr77/zYUdai+VWC
 HKV7RJzJ/6292hpBnRrD2VyNhnMow02/gO7HUXWzzZjpBSPiJmRR7VhiAm4HyW7A0izDf/3P6eI
 tbvTZUzRTSF97/F+fIhem+htcYaCoa+o9dFaBtXCER7/wzddsogOrgwCuvb1cRtY4M8Tti7UA2Y
 /S9yDLFPuJjsyFXrL/dh87wu0lmj8YzmnLXns+8s55OuDCgOK6srp/TmJPXQ3G9zbweUuvP939r
 euDQdb+vKlMpgv1j+qw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

Document the TCSR register block on the Qualcomm Seca SoC.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
This depends on the series fixing the compatible for the Seca TCSR Clock
Controller[1].

[1] https://lore.kernel.org/all/20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com/
---
 Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
index e8a681b5e6ad735e67dae93cb6678730f9ac621e..9bcbeb7a932060166bb48804cfcdb06d634104e5 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
@@ -37,6 +37,7 @@ properties:
           - qcom,sdx55-tcsr
           - qcom,sdx65-tcsr
           - qcom,sdx75-tcsr
+          - qcom,seca-tcsr
           - qcom,shikra-tcsr
           - qcom,sm4450-tcsr
           - qcom,sm6115-tcsr

---
base-commit: 5fa7aeef795f0a0e9803b0413b57983709ceff5b
change-id: 20261215-seca-tcsr-4099612efb68
prerequisite-message-id: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
prerequisite-patch-id: 43e87e951b0b4336389ad19103cb14b36b054f6c
prerequisite-patch-id: 68428bd91eb89b4e776c10b9d8327fc94cd04132

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

